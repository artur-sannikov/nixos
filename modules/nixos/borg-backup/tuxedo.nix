{ self, ... }:
{
  flake.modules.nixos.borg-backup-tuxedo = self.lib.mkBorgBackup {
    hostName = "tuxedo";
  };
}
