let
  theme = import ./_theme.nix;
  inherit (theme) mocha;

  mkCapsule =
    fill:
    {
      capsule = true;
      capsule_fill = fill;
      color = mocha.base;
    };
in
{
  flake.modules.homeManager.noctalia = {
    programs.noctalia.settings.widget = {
      cpu = mkCapsule mocha.lavender;
      ram = mkCapsule mocha.blue;

      clock.format = "  %A, %e %B %H:%M";
      media.hide_when_no_media = true;

      battery = (mkCapsule mocha.green) // {
        hide_when_full = true;
        hide_when_plugged = false;
      };

      bluetooth = mkCapsule mocha.blue;
      brightness = mkCapsule mocha.yellow;
      keyboard_layout = mkCapsule mocha.lavender;
      network = (mkCapsule mocha.teal) // {
        show_label = false;
      };
      nightlight = mkCapsule mocha.sky;
      notifications = (mkCapsule mocha.maroon) // {
        hide_when_no_unread = true;
      };
      session = {
        color = mocha.text;
        icon_color = mocha.text;
      };
      volume = mkCapsule mocha.sapphire;
    };
  };
}
