{ config, lib, ... }: {
  options.packages = lib.mkOption {
    type = lib.types.attrsOf (lib.types.functionTo lib.types.package);
    default = { };
  };

  config = {
    perSystem = { pkgs, ... }: {
      packages = builtins.intersectAttrs config.packages pkgs;
    };
    flake.overlays.additions =
      final: _prev: builtins.mapAttrs (_: pkg: final.callPackage pkg { }) config.packages;
  };
}
