{
  flake.modules.nixos.ssh = {
    programs = {
      ssh = {
        startAgent = true;
      };
    };
    # Avoid conflicting with the OpenSSH agent enabled above
    services.gnome.gcr-ssh-agent.enable = false;
  };
}
