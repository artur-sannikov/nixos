{
  flake.modules.homeManager.noctalia = {
    programs.noctalia.settings.widget = {
      clock.format = "%H:%M %a %b %e";

      media = {
        hide_when_no_media = false;
        max_length = 240;
      };

      network.show_label = false;

      battery = {
        hide_when_full = true;
      };

      workspaces = {
        style = "regular";
        show_labels = true;
        label_source = "id";
      };
    };
  };
}
