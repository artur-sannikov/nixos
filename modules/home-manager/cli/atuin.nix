{
  flake.modules.homeManager.cli = {
    programs = {
      atuin = {
        enable = true;
        enableZshIntegration = true;
        enableBashIntegration = true;
        settings = {
          update_check = false;
          inline_height = 25;
        };
      };
    };
  };
}
