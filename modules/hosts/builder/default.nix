{
  inputs,
  self,
  ...
}:
{
  flake = {
    nixosConfigurations.builder = self.lib.mkNixos {
      hostName = "builder";
      modules = [
        ./_disko.nix
        ./_hardware-configuration.nix
        (
          { pkgs, ... }:
          {
            nix.settings = {
              max-jobs = 4;
              cores = 2;
            };

            environment.systemPackages = [
              pkgs.attic-client
              pkgs.nix-eval-jobs
            ];

            users = {
              users = {
                artur = {
                  openssh = {
                    authorizedKeys.keys = [
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJMZJpTUgJSW8XTfLyURldokF828j3G8yOR45xjFQX/H"
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFgZdLpHM/8kW/dpJPt4UFF3sR8/0NRCLhs7Ri6Q8KFR"
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHtE3vYbcfqCKSjLOJQFVqin2pGH3IxmpV9/db1Q5SNw"
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIg5flCG15d2sCZSZV68l150e5EP7nhrxC+C0Px643hE root@pve2"
                      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKy+KQZsK3B2Lsh3sNxcyWNridSNyOFmyGMI/dVSBYM8 forgejo-ci@builder"
                    ];
                  };
                };
              };
            };
          }
        )
        inputs.disko.nixosModules.disko
      ]
      ++ (with self.modules.nixos; [
        grub-efi
        server
        users-artur
        qemuguest
        zramswap
      ]);
    };
  };
}
