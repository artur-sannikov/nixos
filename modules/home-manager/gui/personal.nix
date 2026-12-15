{ inputs, ... }:
{
  # Personal apps
  flake.modules.homeManager.gui-personal = { pkgs, ... }: {
    imports = with inputs.self.modules.homeManager; [
      gaming
      gui
    ];
    home.packages =
      with pkgs;
      [
        kdePackages.konversation
        moonlight-qt
        monero-gui
        picard
        signal-desktop
        rustdesk-flutter
        telegram-desktop
        tor-browser
      ]
      ++ (with pkgs.stable; [
        audacity
        calibre
        flacon
      ]);
  };
}
