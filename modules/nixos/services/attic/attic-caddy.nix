{ inputs, ... }:
{
  flake.modules.nixos.attic = {
    imports = with inputs.self.modules.nixos; [
      caddy
    ];
    services = {
      caddy = {
        virtualHosts = {
          "cache.asannikov.com" = {
            extraConfig = ''
              header {
                Strict-Transport-Security "max-age=31536000"
              }
              reverse_proxy http://localhost:8080
            '';
          };
        };
      };
    };
  };
}
