{
  flake.modules.homeManager.noctalia =
    { osConfig, ... }:
    let
      host = osConfig.networking.hostName;

      mkClock =
        {
          output,
          cx,
          cy,
          refWidth,
          refHeight,
          boxWidth,
          boxHeight,
          format,
        }:
        {
          type = "clock";
          inherit output cx cy;
          placement_width = refWidth;
          placement_height = refHeight;
          box_width = boxWidth;
          box_height = boxHeight;
          settings = {
            clock_style = "digital";
            inherit format;
            center_text = true;
            font_family = "Dancing Script";
            color = "on_surface";
            background = false;
            shadow = false;
          };
        };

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

      mkWidgets =
        {
          output,
          refWidth,
          refHeight,
          timeCy,
          dateCy,
          loginCy,
        }:
        {
          clock_time = mkClock {
            inherit output refWidth refHeight;
            cx = refWidth / 2.0;
            cy = timeCy;
            boxWidth = 944.0;
            boxHeight = 160.0;
            format = "{:%H:%M %p}";
          };

          clock_date = mkClock {
            inherit output refWidth refHeight;
            cx = refWidth / 2.0;
            cy = dateCy;
            boxWidth = 800.0;
            boxHeight = 110.0;
            format = "{:%A, %d %B}";
          };

          "lockscreen-login-box@${output}" = loginBox {
            inherit output refWidth refHeight;
            cx = refWidth / 2.0;
            cy = loginCy;
          };
        };

      widgets =
        if host == "desktop" then
          mkWidgets {
            output = "DP-2";
            refWidth = 3072.0;
            refHeight = 1728.0;
            timeCy = 302.0;
            dateCy = 423.0;
            loginCy = 1609.0;
          }
        else if host == "tuxedo" then
          mkWidgets {
            output = "eDP-1";
            refWidth = 1645.0;
            refHeight = 1028.0;
            timeCy = 146.0;
            dateCy = 267.0;
            loginCy = 909.0;
          }
        else
          { };
    in
    {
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
