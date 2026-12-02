{
  flake.modules.homeManager.noctalia =
    { osConfig, ... }:
    let
      host = osConfig.networking.hostName;
      mkVisualizer =
        {
          output,
          cx ? 760.0,
          cy ? 980.0,
          width ? 1200.0,
          height ? 140.0,
          refWidth ? 1920.0,
          refHeight ? 1080.0,
        }:
        {
          type = "audio_visualizer";
          inherit output cx cy;

          placement_width = refWidth;
          placement_height = refHeight;

          box_width = width;
          box_height = height;
          rotation = 0.0;

          settings = {
            bands = 64;
            mirrored = true;
            centered = true;
            show_wave = false;
            show_when_idle = false;
            background = false;
            color_1 = "primary";
            color_2 = "secondary";
          };
        };

      widgets =
        if host == "desktop" then
          {
            # Desktop: DP-2, 3840x2160.
            audio_visualizer_dp2 = mkVisualizer {
              output = "DP-2";
              cx = 1520.0;
              cy = 2040.0;
              width = 1600.0;
              height = 180.0;
              refWidth = 3840.0;
              refHeight = 2160.0;
            };
          }
        else if host == "ty" then
          {
            # Work laptop
            audio_visualizer_edp1 = mkVisualizer {
              output = "eDP-1";
            };
            audio_visualizer_hdmi = mkVisualizer {
              output = "HDMI-A-1";
            };
            audio_visualizer_dp5 = mkVisualizer {
              output = "DP-5";
            };
          }
        else
          {
            # Tuxedo
            audio_visualizer_edp1 = mkVisualizer {
              output = "eDP-1";
              cx = 822.5;
              cy = 1030.0;
              refWidth = 1645.0;
              refHeight = 1028.0;
            };
          };
    in
    {
      programs.noctalia.settings.desktop_widgets = {
        enabled = true;
        schema_version = 2;

        widget_order = builtins.attrNames widgets;
        widget = widgets;
      };
    };
}
