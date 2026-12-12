{
  flake.modules.nixos.fonts = { pkgs, ... }: {
    fonts = {
      enableDefaultPackages = true;
      fontconfig = {
        useEmbeddedBitmaps = true;
      };
      packages = with pkgs; [
        corefonts
        dancing-script
        font-awesome
        nerd-fonts.jetbrains-mono
        nerd-fonts.sauce-code-pro
        nerd-fonts.ubuntu-sans
        open-sans
        roboto
        source-code-pro
        vista-fonts
      ];
    };
  };
}
