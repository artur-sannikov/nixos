{
  flake.modules.homeManager.gui =
    { config, pkgs, ... }:
    let
      # Stylix is Catppuccin Mocha (base16), so reuse those colors instead of
      # Luciole's built-in violet-heavy palette.
      c = config.lib.stylix.colors.withHashtag;

      common = {
        on_primary = c.base00;
        primary_container = c.base02;
        on_primary_container = c.base05;

        secondary = c.base09; # peach
        on_secondary = c.base00;
        secondary_container = c.base02;
        on_secondary_container = c.base05;

        tertiary = c.base0C; # teal
        on_tertiary = c.base00;
        tertiary_container = c.base02;
        on_tertiary_container = c.base05;

        error = c.base08;
        on_error = c.base00;
        error_container = c.base02;
        on_error_container = c.base05;

        surface = c.base00;
        on_surface = c.base05;
        on_surface_variant = "#a6adc8"; # Catppuccin subtext0
        surface_container_low = c.base01;
        surface_container = c.base02;
        surface_container_high = c.base03;
        surface_container_highest = c.base04;

        outline_variant = c.base04;
        shadow = "#000000";
        scrim = "#000000";

        # Surface 1 instead of the bright violet default
        hover = c.base03;
        on_hover = c.base05;
      };

      autoPalette = common // {
        primary = c.base0D; # blue
      };

      darkPalette = common // {
        primary = c.base0E; # mauve
      };
    in
    {
      xdg.configFile."luciole/colors.toml".source =
        (pkgs.formats.toml { }).generate "luciole-colors.toml"
          {
            colors = autoPalette;
            dark = darkPalette;
          };
    };
}
