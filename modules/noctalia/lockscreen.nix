{
  flake.modules.homeManager.noctalia =
    { osConfig, ... }:
    let
      host = osConfig.networking.hostName;

      # That's for centering the clock
      desktopClockCx = 1468.0;

      panel = output: {
        inherit output;
        rotation = 0.0;
        settings = {
          background = true;
          background_color = "surface_container";
          background_opacity = 0.55;
          background_radius = 16.0;
        };
      };

      widgets =
        if host == "desktop" then
          {
            clock_time = {
              type = "clock";
              output = "DP-2";
              cx = desktopClockCx;
              cy = 302.0;
              placement_height = 1728.0;
              placement_width = 3072.0;
              box_height = 220.0;
              box_width = 1000.0;
              settings = {
                clock_style = "digital";
                format = "{:%H:%M %p}";
                center_text = true;
                font_family = "Dancing Script";
                color = "on_surface";
                background = false;
                shadow = false;
              };
            };

            clock_date = {
              type = "clock";
              output = "DP-2";
              cx = desktopClockCx;
              cy = 423.0;
              placement_height = 1728.0;
              placement_width = 3072.0;
              box_height = 110.0;
              box_width = 800.0;
              settings = {
                clock_style = "digital";
                format = "{:%A, %d %B}";
                center_text = true;
                font_family = "Dancing Script";
                color = "on_surface";
                background = false;
                shadow = false;
              };
            };
          }
        else
          {
            clock_main = {
              type = "clock";
              output = "eDP-1";
              cx = 960.0;
              cy = 320.0;
              placement_width = 1920.0;
              placement_height = 1080.0;
              settings = {
                format = "{:%H:%M}\n{:%A, %B %e}";
                color = "on_surface";
                font_family = osConfig.stylix.fonts.monospace.name;
                background = false;
                shadow = true;
              };
            };

            calendar_main = panel "eDP-1" // {
              type = "calendar";
              cx = 480.0;
              cy = 460.0;
              placement_width = 1920.0;
              placement_height = 1080.0;
              settings = (panel "eDP-1").settings // {
                show_events = true;
                show_week_numbers = false;
              };
            };

            weather_main = panel "eDP-1" // {
              type = "weather";
              cx = 1440.0;
              cy = 460.0;
              placement_width = 1920.0;
              placement_height = 1080.0;
              settings = (panel "eDP-1").settings;
            };

            media_main = panel "eDP-1" // {
              type = "media_player";
              cx = 960.0;
              cy = 760.0;
              placement_width = 1920.0;
              placement_height = 1080.0;
            };
          };
    in
    {
      programs.noctalia.settings.lockscreen_widgets = {
        enabled = true;
        schema_version = 2;

        widget_order = builtins.attrNames widgets;
        widget = widgets;
      };
    };
}
