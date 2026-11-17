{
  flake.modules.nixos.nix-maintenance = {
    nix = {
      # Hard link identical files in nix store
      optimise = {
        automatic = true;
        dates = [ "18:00" ];
      };
      gc = {
        automatic = true;
        dates = [ "weekly" ];
        options = "--delete-older-than 30d";
      };
    };
  };
}
