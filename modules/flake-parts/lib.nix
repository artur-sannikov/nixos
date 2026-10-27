{ self, inputs, ... }:
{
  flake.lib = {
    username = "artur";
    mkNixos =
      {
        hostName,
        system ? "x86_64-linux",
        username ? self.lib.username,
        modules,
      }:
      inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit username; };
        modules = modules ++ [
          { networking.hostName = hostName; }
        ];
      };
  };
}
