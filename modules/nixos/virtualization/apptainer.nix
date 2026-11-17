{
  flake.modules.nixos.virtualization = { pkgs, ... }: {
    programs = {
      singularity = {
        enable = true;
        package = pkgs.apptainer;
      };
    };
  };
}
