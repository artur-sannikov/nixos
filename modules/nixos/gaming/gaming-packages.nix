{
  flake.modules.nixos.gaming-packages =
    { pkgs, ... }:
    {
      environment = {
        systemPackages = with pkgs; [
          protonup-ng
          protonup-qt
          protontricks
          umu-launcher
        ];
      };
    };
}
