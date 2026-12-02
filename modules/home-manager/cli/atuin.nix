{
  flake.modules.homeManager.cli = {
    programs = {
      atuin = {
        enable = true;
        daemon = {
          enable = true;
          logLevel = "warn";
        };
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
            AlertInfo = "#a6e3a1";
            AlertWarn = "#fab387";
            AlertError = "#f38ba8";
            Annotation = "#89b4fa";
            Base = "#cdd6f4";
            Guidance = "#9399b2";
            Important = "#f38ba8";
            Title = "#89b4fa";
          };
        };
      };
    };
  };
}
