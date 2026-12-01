{
  flake.modules.homeManager.noctalia = {
    programs.noctalia.settings.idle.behavior = {
      screen-off = {
        enabled = true;
        timeout = 300;
        action = "screen_off";
      };
      lock = {
        enabled = true;
        timeout = 600;
        action = "lock";
      };
    };
  };
}
