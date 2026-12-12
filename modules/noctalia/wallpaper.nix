{
  flake.modules.homeManager.noctalia =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      noctalia = lib.getExe config.programs.noctalia.package;

      morningWallpaper = pkgs.fetchurl {
        url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/landscapes/tropic_island_morning.jpg";
        hash = "sha256-v/NHtilkniGu+PXRegl24nMawu68b9HyzjykoXENb/M=";
      };

      dayWallpaper = pkgs.fetchurl {
        url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/landscapes/tropic_island_day.jpg";
        hash = "sha256-Zm3G+c64Lr9jnG4CyhaNgE+W3VIQsODDxwDwvM+E2Qs=";
      };

      eveningWallpaper = pkgs.fetchurl {
        url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/landscapes/tropic_island_evening.jpg";
        hash = "sha256-fa3xNinJ9H/W5wS9nHE00aqLhRPY3EslDYUryhvwZ7k=";
      };

      nightWallpaper = pkgs.fetchurl {
        url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/landscapes/tropic_island_night.jpg";
        hash = "sha256-Fm800h7CbEHqcPDL7oKSBSIpGBhEWLFS6ioV5qM0SVw=";
      };

      applyScheduledWallpaper = pkgs.writeShellScript "noctalia-wallpaper-schedule" ''
        set -e pipefail

        hour="$(${pkgs.coreutils}/bin/date +%H)"
        if [ "$hour" -ge 22 ] || [ "$hour" -lt 7 ]; then
          image='${nightWallpaper}'
        elif [ "$hour" -lt 10 ]; then
          image='${morningWallpaper}'
        elif [ "$hour" -lt 17 ]; then
          image='${dayWallpaper}'
        else
          image='${eveningWallpaper}'
        fi

        for _ in $(${pkgs.coreutils}/bin/seq 1 30); do
          if ${noctalia} msg wallpaper-set "$image" >/dev/null 2>&1; then
            exit 0
          fi
          ${pkgs.coreutils}/bin/sleep 1
        done

        echo "Noctalia did not accept the scheduled wallpaper change" >&2
        exit 1
      '';
    in
    {
      programs.noctalia.settings.wallpaper = {
        transition = [ "fade" ];
        transition_duration = 900;
      };

      systemd.user.services.noctalia-wallpaper = {
        Unit.Description = "Apply the scheduled Noctalia wallpaper";
        Service = {
          Type = "oneshot";
          ExecStart = "${applyScheduledWallpaper}";
        };
      };

      systemd.user.timers.noctalia-wallpaper = {
        Unit.Description = "Switch Noctalia wallpaper at 07:00, 10:00, 17:00 and 22:00";
        Timer = {
          OnCalendar = [
            "*-*-* 07:00:00"
            "*-*-* 10:00:00"
            "*-*-* 17:00:00"
            "*-*-* 22:00:00"
          ];
          Persistent = true;
          Unit = "noctalia-wallpaper.service";
        };
        Install.WantedBy = [ "timers.target" ];
      };
    };
}
