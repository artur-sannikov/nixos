{ self, inputs, ... }:
let
  mkBorgBackup =
    { hostName }:
    {
      config,
      lib,
      pkgs,
      username,
      ...
    }:
    {
      sops = {
        secrets = {
          "borg/${hostName}-ssh-key" = { };
          "borg/${hostName}-passphrase" = { };
          "borg/known-hosts" = { };
          "borg/borgmatic-ntfy-token" = { };
        };
      };
      systemd = {
        timers.borgmatic.timerConfig = {
          OnCalendar = lib.mkForce "0/4:00:00";
          Persistent = true;
        };
        services.borgmatic.serviceConfig = {
          # Load ntfy topic and access token as systemd credential
          LoadCredential = [
            "borgmatic_ntfy_token:${config.sops.secrets."borg/borgmatic-ntfy-token".path}"
          ];
        };
      };
      services.borgmatic = {
        enable = true;
        settings = {
          source_directories = [
            "/home/${username}/Desktop"
            "/home/${username}/Documents"
            "/home/${username}/Maildir"
            "/home/${username}/Zotero"
            "/home/${username}/.config"
            "/home/${username}/.gnupg"
            "/home/${username}/.ssh"
            "/home/${username}/.thunderbird"
            "/home/${username}/.librewolf"
            "/home/${username}/.contacts"
          ];
          repositories = [
            {
              path = "ssh://u672686@u672686.your-storagebox.de:23/./borg-backups/${hostName}";
              label = hostName;
            }
          ];
          encryption_passcommand = "cat ${config.sops.secrets."borg/${hostName}-passphrase".path}";
          ssh_command = ''
            ssh
              -i ${config.sops.secrets."borg/${hostName}-ssh-key".path}
              -o IdentitiesOnly=yes
              -o UserKnownHostsFile=${config.sops.secrets."borg/known-hosts".path}
          '';
          compression = "auto,zstd";
          keep_within = "1d";
          keep_daily = 7;
          keep_weekly = 4;
          keep_monthly = 6;

          checkpoint_interval = 300;

          exclude_patterns = [
            "**/.DS_Store"
            "**/.direnv"
            "**/*.swp"

            "**/.RData"
            "**/.RDataTmp"
            "**/.Rhistory"
            "**/.Rapp.history"

            "**/node_modules"
            "**/.npm"
            "**/.yarn"
            "**/.pnpm-store"

            "**/__pycache__"
            "**/.venv"
            "**/venv"

            # Can be redownloaded
            "**/*.iso"

            # Nix results can be big
            "**/result"

            # Nixpkgs repo
            "**/nixpkgs"

            # Old config
            "/home/${username}/.config/.config.old"
          ];

          checks = [
            {
              name = "repository";
              frequency = "2 weeks";
            }
            {
              name = "archives";
              frequency = "4 weeks";
            }
          ];

          ntfy = {
            topic = "borg-backups";
            access_token = "{credential systemd borgmatic_ntfy_token}";
            server = "https://ntfy.asannikov.com";
            start = {
              title = "Backup started";
              message = "Starting backup on ${hostName}";
              priority = "low";
            };
            finish = {
              title = "Backup finished";
              message = "Backup completed successfully on ${hostName}";
              priority = "low";
            };

            fail = {
              title = "Backup failed";
              message = "Backup failed on ${hostName}";
              priority = "max";
            };
            states = [
              "start"
              "finish"
              "fail"
            ];
          };
        };
      };
      environment.systemPackages = [ pkgs.borgbackup ];
    };
in
{
  flake.lib = {
    username = "artur";
    inherit mkBorgBackup;
    mkNixos =
      {
        hostName,
        system ? "x86_64-linux",
        username ? self.lib.username,
        modules,
      }:
      inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit username; };
        modules = modules ++ [
          { networking.hostName = hostName; }
        ];
      };
  };
}
