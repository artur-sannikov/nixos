{ inputs, ... }:
let
  secretspath = toString inputs.nix-secrets;
in
{
  flake.modules.nixos.sops = {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];
    sops = {
      defaultSopsFile = "${secretspath}/secrets.yaml";
      validateSopsFiles = false;
      age = {
        sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
        keyFile = "/var/lib/sops-nix/key.txt";
        generateKey = true;
      };
    };
  };
  flake.modules.homeManager.sops =
    { config, ... }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];
      sops = {
        defaultSopsFile = "${secretspath}/secrets.yaml";
        validateSopsFiles = false;
        age = {
          keyFile = "${config.xdg.configHome}/sops/age/keys.txt";
        };
      };
    };
}
