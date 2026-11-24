{
  flake.modules.nixos.sillytavern =
    { username, ... }:
    {
      virtualisation.oci-containers = {
        backend = "podman";
        containers = {
          sillytavern = {
            image = "ghcr.io/sillytavern/sillytavern:latest";
            ports = [
              "127.0.0.1:8000:8000"
            ];
            labels = {
              "io.containers.autoupdate" = "registry";
            };
            volumes = [
              "/home/${username}/podman/sillytavern/config:/home/node/app/config"
              "/home/${username}/podman/sillytavern/data:/home/node/app/data"
              "/home/${username}/podman/sillytavern/plugins:/home/node/app/plugins"
            ];
          };
        };
      };
    };
}
