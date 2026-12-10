let
  theme = import ./_theme.nix;
  inherit (theme) barRadius uiScale;
in
{
  flake.modules.homeManager.noctalia =
    { config, ... }:
    {
      programs = {
        noctalia = {
          settings = {
            bar.main = {
              # See default settings https://docs.noctalia.dev/v5/bar/#_top
              # I force them to be this way
              position = "top";
              enabled = true;
              auto_hide = false;
              smart_auto_hide = false;
              show_on_workspace_switch = true;
              reserve_space = true;
              layer = "top";

              thickness = 30;
              background_opacity = 0.40;
              border = "outline_variant";
              border_width = 0.0;
              shadow = true;
              contact_shadow = false;
              panel_overlap = 1;

              radius_top_left = barRadius;
              radius_top_right = barRadius;
              radius_bottom_left = barRadius;
              radius_bottom_right = barRadius;

              concave_edge_corners = false;
              margin_ends = 24;
              margin_edge = 4;
              margin_opposite_edge = 0;
              padding = 14;
              widget_spacing = 8;
              hover_highlight = true;
              scale = uiScale;
              font_weight = 500;
              font_family = config.stylix.fonts.monospace.name;

              capsule = true;
              capsule_fill = "surface_container";
              capsule_thickness = 0.84;
              capsule_opacity = 0.5;
              capsule_padding = 10;
              color = "on_surface";

              start = [
                "network"
                "group:resources"
                "tray"
                "media"
                "workspaces"
              ];
              center = [
                "clock"
              ];
              end = [
                "group:sound"
                "group:display"
                "battery"
                "notifications"
                "keyboard_layout"
                "session"
              ];
              capsule_group = [
                {
                  id = "resources";
                  padding = 16;
                  widget_spacing = 16;
                  opacity = 0.5;
                  members = [
                    "cpu"
                    "ram"
                  ];
                }
                {
                  id = "sound";
                  padding = 16;
                  opacity = 0.5;
                  members = [
                    "volume"
                    "bluetooth"
                  ];
                }
                {
                  id = "display";
                  padding = 16;
                  opacity = 0.5;
                  members = [
                    "brightness"
                    "nightlight"
                  ];
                }
              ];
            };
          };
        };
      };
    };
}
