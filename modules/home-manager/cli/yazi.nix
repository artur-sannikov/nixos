{
  flake.modules.homeManager.cli = {
    programs = {
      yazi = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = true;
        settings = {
          manager = {
            show_hidden = true;
          };
        };

        # New behavior > 26.05
        shellWrapperName = "y";
      };
    };
  };
}
