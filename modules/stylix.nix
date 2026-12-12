{ inputs, ... }:
{
  flake = {
    modules = {
      nixos.stylix = { pkgs, ... }: {
        imports = [ inputs.stylix.nixosModules.stylix ];
        stylix = {
          enable = true;
          image = pkgs.fetchurl {
            url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/landscapes/tropic_island_morning.jpg";
            hash = "sha256-v/NHtilkniGu+PXRegl24nMawu68b9HyzjykoXENb/M=";
          };
          targets = {
            # Explicitly enable fonts
            fontconfig = {
              enable = true;
            };
          };
          fonts = {
            sizes = {
              applications = 16;
              terminal = 16;
              desktop = 14;
              popups = 14;
            };
            serif = {
              name = "UbuntuSans Nerd Font";
              package = pkgs.nerd-fonts.ubuntu-sans;
            };
            sansSerif = {
              name = "Inter";
              package = pkgs.inter;
            };
            monospace = {
              name = "Iosevka Nerd Font Mono";
              package = pkgs.nerd-fonts.iosevka;
            };
            emoji = {
              name = "Noto Color Emoji";
              package = pkgs.noto-fonts-color-emoji;
            };
          };
          icons = {
            enable = true;
            package = pkgs.papirus-icon-theme;
            dark = "Papirus-Dark";
            light = "Papirus-Light";
          };
          base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
          cursor = {
            package = pkgs.catppuccin-cursors.mochaDark;
            name = "catppuccin-mocha-dark-cursors";
            size = 32;
          };
          opacity = {
            terminal = 0.85;
            desktop = 0.85;
          };
        };
      };
      homeManager.stylix = {
        stylix = {
          targets = {
            nixvim = {
              enable = false;
            };
            obsidian.vaultNames = [ "notes" ];
          };
        };
        home = {
          pointerCursor = {
            enable = true;
          };
        };
      };
    };
  };
}
