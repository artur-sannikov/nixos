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
          settings = {
            storage = {
              driver = "overlay";
            };
          };
        };
      };
    };
  };
}
