{ self, ... }:
{
  flake.modules.nixos.borg-backup-desktop = self.lib.mkBorgBackup {
    hostName = "desktop";
  };
}
