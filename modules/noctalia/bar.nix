let
  theme = import ./_theme.nix;
  inherit (theme) barRadius capsuleRadius uiScale;
in
{
  flake.modules.homeManager.noctalia =
    { config, ... }:
    {
      programs.noctalia.settings.bar.main = {
        # See default settings https://docs.noctalia.dev/v5/bar/#_top
        # I force them to be this way
        position = "top";
        enabled = true;
        auto_hide = false;
        smart_auto_hide = false;
        show_on_workspace_switch = true;
        reserve_space = true;
        layer = "top";

        thickness = 50;
        background_opacity = 0.75;
        border = "outline";
        border_width = 0.0;
        shadow = true;
        contact_shadow = false;
        panel_overlap = 1;

        radius_top_left = barRadius;
        radius_top_right = barRadius;
        radius_bottom_left = barRadius;
        radius_bottom_right = barRadius;

        concave_edge_corners = true;
        margin_ends = 100;
        margin_edge = 0;
        margin_opposite_edge = 0;
        padding = 14;
        widget_spacing = 8;
        hover_highlight = true;
        scale = uiScale;
        font_weight = 600;
        font_family = config.stylix.fonts.sansSerif.name;

        # Default capsule style for all widgets on this bar (see Widget Capsule section)
        capsule = false;
        capsule_fill = "surface_variant";
        capsule_thickness = 0.76; # capsule size across the bar as a fraction of bar thickness (1.0 fills the bar)
        capsule_radius = capsuleRadius;
        capsule_opacity = 1.0;

        start = [
          "ram"
          "cpu"
          "battery"
        ];
        center = [
          "clock"
          "media"
        ];
        end = [
          "tray"
          "notifications"
          "volume"
          "bluetooth"
          "brightness"
          "keyboard_layout"
          "network"
          "nightlight"
          "session"
        ];
      };
    };
}
