{
  flake.modules.homeManager.noctalia =
    { osConfig, ... }:
    let
      host = osConfig.networking.hostName;

      # That's for centering the clock
      desktopClockCx = 1440.0;

      loginBox =
        {
          output,
          cx,
          cy,
          refWidth,
          refHeight,
        }:
        {
          type = "login_box";
          inherit output cx cy;
          placement_width = refWidth;
          placement_height = refHeight;
          settings = {
            layout = "compact";

            show_session_buttons = false;
            show_media = false;
            show_media_controls = false;
            show_weather = false;

            show_password_reveal = false;
            show_login_button = false;
            show_keyboard_layout = true;

            show_unlock_hint = false;
            show_caps_lock = true;

            center_password_text = true;
            background_opacity = 0.0;
            background_radius = 0.0;
            input_opacity = 0.4;
            input_radius = 32.0;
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

            "lockscreen-login-box@DP-2" = loginBox {
              output = "DP-2";
              cx = desktopClockCx;
              cy = 1609.0;
              refWidth = 3072.0;
              refHeight = 1728.0;
            };
          }
        else
          { };
    in
    {
      # One calm transition instead of a random effect from the full pool.
      programs.noctalia.settings.lockscreen = {
        transition = [ "fade" ];
        transition_duration = 900;
      };

      programs.noctalia.settings.lockscreen_widgets = {
        enabled = true;
        schema_version = 2;

        widget_order = builtins.attrNames widgets;
        widget = widgets;
      };
    };
}
