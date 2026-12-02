{
  flake.modules.homeManager.cli =
    { config, ... }:
    let
      colors = config.lib.stylix.colors.withHashtag;
    in
    {
      programs = {
        atuin = {
          enable = true;
          enableZshIntegration = true;
          enableBashIntegration = true;

          forceOverwriteSettings = true;

          settings = {
            update_check = false;
            inline_height = 25;

            # https://github.com/catppuccin/atuin/blob/main/themes/mocha/catppuccin-mocha-blue.toml
            theme.name = "catppuccin-mocha-blue";
            enter_accept = true;
          };

          themes."catppuccin-mocha-blue" = {
            theme.name = "catppuccin-mocha-blue";

            colors = {
              AlertInfo = colors.base0B;
              AlertWarn = colors.base09;
              AlertError = colors.base08;
              Annotation = colors.base0D;
              Base = colors.base05;
              Guidance = colors.base04;
              Important = colors.base08;
              Title = colors.base0D;
              Muted = colors.base04;
              SyntaxCommand = colors.base0D;
              SyntaxFlag = colors.base0E;
              SyntaxString = colors.base0B;
              SyntaxVariable = colors.base0C;
              SyntaxOperator = colors.base0A;
              SyntaxComment = colors.base04;
            };
          };
        };
      };
    };
}
