{
  flake.modules.nixos.virtualization = {
    virtualisation = {
      podman = {
        enable = true;
        autoPrune = {
          enable = true;
          flags = [
            "--all"
          ];
        };
      };
      containers = {
        storage = {
          rootless = {
            settings = {
              # defaults
              storage = {
                driver = "overlay";
                graphroot = "/var/lib/containers/storage";
                runroot = "/run/containers/storage";
              };
            };
          };
        };
      };
    };
  };
}
