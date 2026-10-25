{
  flake.modules.homeManager.cli =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        mcp-nixos
      ];
      programs = {
        opencode = {
          enable = true;
          settings = {
            mcp = {
              mcp-nixos = {
                type = "local";
                command = [ "mcp-nixos" ];
                enabled = true;
              };
            };
          };
        };
      };
    };
}
