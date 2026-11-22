{
  flake.modules.nixos.immich =
    { config, ... }:
    let
      # Caddy reverse proxy
      caddyProxyIp = "192.168.40.26";
    in
    {
      # Mount NFS
      fileSystems = {
        "/mnt/nas/photos" = {
          device = "192.168.20.5:/mnt/tank/personal/photos";
          fsType = "nfs";
          options = [
            "x-systemd.automount"
            "nofail"
            "noauto"
            "_netdev"
          ];
        };
      };

      users = {
        groups = {
          immich = {
            gid = 1002;
          };
        };
      };

      services = {
        immich = {
          enable = true;
          user = "immich";
          group = "immich";
          openFirewall = false;
          host = "0.0.0.0";
          mediaLocation = "/mnt/nas/photos";
          environment = {
            IMMICH_TRUSTED_PROXIES = caddyProxyIp;
          };
        };
      };

      networking = {
        firewall = {
          enable = true;
          # Immich is only reachable from the Caddy proxy
          extraCommands = ''
            iptables -A nixos-fw -s ${caddyProxyIp} -p tcp --dport ${toString config.services.immich.port} -j nixos-fw-accept
          '';
        };
      };
    };
}
