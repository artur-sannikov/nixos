{ lib, inputs, ... }:
{
  flake.modules.nixos.plasma-de =
    { pkgs, ... }:
    {
      services = {
        xserver = {
          enable = false;
        };
        displayManager = {
          plasma-login-manager = {
            enable = lib.mkDefault true;
          };
        };
        desktopManager = {
          plasma6 = {
            enable = true;
          };
        };
      };
      environment = {
        plasma6 = {
          excludePackages = with pkgs.kdePackages; [
            elisa
            konsole
            kmail
            qrca
            plasma-browser-integration
          ];
        };
      };
    };
  flake.modules.homeManager.plasma-de = {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];
  };
}
