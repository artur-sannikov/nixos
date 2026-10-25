{ inputs, ... }:
{
  flake.modules.nixos.base = {
    imports = with inputs.self.modules.nixos; [
      earlyoom
      nix-maintenance
      nixpkgs
      nix
      sops
      sudo
      tailscale
      users
    ];
    system = {
      stateVersion = "24.05";
    };
  };
}
