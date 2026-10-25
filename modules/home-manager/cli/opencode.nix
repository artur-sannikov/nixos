{
  flake.modules.homeManager.cli =
    { lib, pkgs, ... }:
    {
      programs = {
        mcp = {
          enable = true;
          servers = {
            mcp-nixos = {
              command = lib.getExe pkgs.mcp-nixos;
            };
          };
        };
        opencode = {
          enable = true;
          enableMcpIntegration = true;
        };
      };
    };
}
