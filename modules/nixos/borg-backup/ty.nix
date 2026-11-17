{ self, ... }:
{
  flake.modules.nixos.borg-backup-ty = self.lib.mkBorgBackup {
    hostName = "ty";
  };
}
