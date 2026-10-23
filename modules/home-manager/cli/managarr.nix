{ inputs, ... }:
{
  flake.modules.homeManager.cli-personal =
    {
      config,
      pkgs,
      ...
    }:
    {
      sops = {
        secrets = {
          "radarr/token" = { };
          "sonarr/token" = { };
        };
      };
      home = {
        packages = with pkgs; [
          managarr
        ];
      };
      sops.templates."managarr".content = ''
        theme: catppuccin-mocha
        radarr:
          - uri: https://radarr.${inputs.nix-secrets.domain}
            api_token: "${config.sops.placeholder."radarr/token"}"
        sonarr:
          - uri: https://sonarr.${inputs.nix-secrets.domain}
            api_token: "${config.sops.placeholder."sonarr/token"}"
      '';

      # Add theme
      xdg.configFile."managarr/themes.yml".text = ''
        - name: catppuccin-mocha
          theme:
            background:
              enabled: true
              color: "#1E1E2E"
            awaiting_import:
              color: "#FAB387"
            indeterminate:
              color: "#F9E2AF"
            default:
              color: "#CDD6F4"
            downloaded:
              color: "#A6E3A1"
            downloading:
              color: "#CBA6F7"
            failure:
              color: "#F38BA8"
            help:
              color: "#89DCEB"
            missing:
              color: "#F38BA8"
            primary:
              color: "#89B4FA"
            secondary:
              color: "#F9E2AF"
            success:
              color: "#A6E3A1"
            system_function:
              color: "#CBA6F7"
            unmonitored:
              color: "#7F849C"
            unmonitored_missing:
              color: "#FAB387"
            unreleased:
              color: "#94E2D5"
            warning:
              color: "#FAB387"
      '';
      xdg.configFile."managarr/config.yml".source =
        config.lib.file.mkOutOfStoreSymlink
          config.sops.templates."managarr".path;
    };
}
