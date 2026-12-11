let
  theme = import ./_theme.nix;
  inherit (theme) uiScale;
in
{
  flake.modules.homeManager.noctalia = {
    programs.noctalia = {
      enable = true;
      settings = {
        # For Niri overview blurred wallpaper
        backdrop.enabled = true;

        accessibility = {
          ui_scale = uiScale; # content scale for panels and non-bar shell UI
          high_contrast = false;
        };

        shell = {
          corner_radius_scale = 1.4;
          button_borders = false;
          animation.speed = 1.15;

          panel = {
            transparency_mode = "glass";
            border_color = "outline_variant";
            open_near_click_control_center = true;
          };

          screen_corners = {
            enabled = true;
            size = 15;
          };

          niri_overview_type_to_launch_enabled = true;
          niri_overview_close_on_launch_enabled = true;
        };

        nightlight = {
          enabled = true;
          temperature_night = 4500;
        };

        location = {
          custom_schedule = true;
          sunrise = "07:30";
          sunset = "21:00";
        };

        osd = {
          orientation = "vertical";
          position_vertical = "center_right";
          scale = 1.15;
        };

        brightness.enable_ddcutil = true; # Control brightness with ddcutil

        dock = {
          enabled = false;
          show_instance_count = false;
        };
      };
    };
  };
}
