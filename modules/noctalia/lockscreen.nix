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
          timeBoxWidth,
          timeBoxHeight,
          format,
        }:
        {
          type = "clock";
          inherit output cx cy;
          placement_width = refWidth;
          placement_height = refHeight;
          box_width = timeBoxWidth;
          box_height = timeBoxHeight;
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
          idSuffix ? "",
          timeBoxWidth ? 944.0,
          timeBoxHeight ? 160.0,
          dateBoxWidth ? 800.0,
          dateBoxHeight ? 110.0,
        }:
        {
          "clock_time${idSuffix}" = mkClock {
            inherit output refWidth refHeight;
            cx = refWidth / 2.0;
            cy = timeCy;
            inherit timeBoxWidth timeBoxHeight;
            format = "{:%H:%M %p}";
          };

          "clock_date${idSuffix}" = mkClock {
            inherit output refWidth refHeight;
            cx = refWidth / 2.0;
            cy = dateCy;
            timeBoxWidth = dateBoxWidth;
            timeBoxHeight = dateBoxHeight;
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
        else if host == "ty" then
          let
            mkTyWidgets =
              output: refWidth: refHeight:
              let
                scale = refHeight / 864.0;
              in
              mkWidgets {
                inherit output refWidth refHeight;
                idSuffix = "@${output}";
                timeBoxWidth = 912.0 * scale;
                timeBoxHeight = 128.0 * scale;
                dateBoxWidth = 800.0 * scale;
                dateBoxHeight = 110.0 * scale;
                timeCy = 128.0 * scale;
                dateCy = 224.0 * scale;
                loginCy = refHeight - 50.0;
              };
          in
          (mkTyWidgets "eDP-1" 1536.0 864.0)
          // (mkTyWidgets "HDMI-A-1" 1920.0 1080.0)
          // (mkTyWidgets "DP-5" 1920.0 1080.0)
        else
          { };
    in
    {
      programs.noctalia.settings.lockscreen = {
        transition = [ "fade" ];
        transition_duration = 900;
        # TY bluriness is too much on a FullHD screen
        blur_intensity = if host == "ty" then 0.3 else 0.5;
      };

      programs.noctalia.settings.lockscreen_widgets = {
        enabled = true;
        schema_version = 2;

        widget_order = builtins.attrNames widgets;
        widget = widgets;
      };
    };
}
