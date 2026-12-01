{
  flake.modules.homeManager.noctalia = {
    programs.noctalia.settings = {
      control_center.hidden_tabs = [
        "weather"
        "screen-time"
      ];
      weather.enabled = false;
    };
  };
}
