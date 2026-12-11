{
  flake.modules.homeManager.mimetypes = {
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "application/json" = "org.kde.kate.desktop";
        "application/pdf" = "org.kde.okular.desktop";
        "application/x-bittorrent" = "org.qbittorrent.qBittorrent.desktop";
        "audio/*" = "vlc.desktop";
        "image/*" = "org.kde.gwenview.desktop";
        "inode/directory" = "dev.noctalia.luciole.desktop";
        "text/html" = "librewolf.desktop";
        "text/markdown" = "retext.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
        "x-scheme-handler/about" = "librewolf.desktop";
        "x-scheme-handler/unknown" = "librewolf.desktop";
        "video/*" = "mpv.desktop";
      };
      # Required for Dolphin?
      associations.added = {
        "application/pdf" = "org.kde.okular.desktop";
        "video/*" = "mpv.desktop";
      };
    };
  };
  flake.modules.nixos.mimetypes =
    { pkgs, ... }:
    {
      # Make dolphin play nicely with mimeTypes
      # https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3217982330
      environment.etc."xdg/menus/applications.menu".source =
        "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
    };
}
