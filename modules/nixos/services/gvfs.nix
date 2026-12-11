{
  # For luciole mainly (Trash, (SFTP/SSH, SMB, WebDAV))
  # https://docs.noctalia.dev/luciole/installation/
  flake.modules.nixos.gvfs = {
    services.gvfs.enable = true;
  };
}
