{
  flake.modules.homeManager.cli =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.mcp-nixos ];

      programs.opencode = {
        enable = true;
      };
    };
}
