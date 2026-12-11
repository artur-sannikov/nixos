# GUI apps without special settings
{
  flake.modules.homeManager.gui =
    {
      pkgs,
      ...
    }:
    {
      home.packages =
        (with pkgs.stable; [
          anki
          hunspell
          hunspellDicts.en_GB-large
          inkscape
          kdePackages.filelight
          kdePackages.kcalc
          kdePackages.okular
          libreoffice-qt-fresh
          onlyoffice-desktopeditors
          retext
        ])
        ++ (with pkgs.master; [
          luciole
        ])
        ++ (with pkgs; [
          mattermost-desktop
          qbittorrent
          seafile-client
          texstudio
          vlc
          zotero
        ]);
    };
}
