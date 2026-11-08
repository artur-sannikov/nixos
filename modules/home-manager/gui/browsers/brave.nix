{ inputs, ... }:
{
  flake.modules.homeManager.gui = {
    imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];
    # programs.chromium = {
    #   packages = pkgs.
    #   enable = true;
    # };
    services.flatpak = {
      enable = true;
      packages = [
        {
          appId = "com.brave.Browser";
          origin = "flathub";
        }
      ];
    };
  };
}
