{
  flake.modules.homeManager.cli =
    { config, ... }:
    let
      esc = builtins.fromJSON ''"\u001b"'';
      colors = config.lib.stylix.colors.withHashtag;
      palette = config.lib.stylix.colors;

      sectionTitle = title: {
        type = "custom";
        format = "${esc}[1m{##${palette.base0D}}${title}${esc}[0m{#}";
      };

      colorDots = {
        type = "colors";
        symbol = "circle";
        brightness = "normal";
        paddingLeft = 2;
      };
    in
    {
      programs = {
        fastfetch = {
          enable = true;
          settings = {
            "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

            logo = {
              type = "builtin";
              source = "nixos";
            };

            display = {
              separator = " · ";
              color = {
                keys = colors.base04;
                output = colors.base05;
                separator = colors.base03;
              };
            };

            modules = [
              colorDots
              "break"
              (sectionTitle "Software")
              {
                type = "os";
                key = "";
              }
              {
                type = "kernel";
                key = "";
              }
              {
                type = "de";
                key = "";
              }
              {
                type = "wm";
                key = "";
              }
              {
                type = "command";
                key = "󰖔";
                text = "noctalia --version | awk '{sub(/^v/, \"\", $2); print \"Noctalia \" $2}'";
              }
              {
                type = "shell";
                key = "";
              }
              {
                type = "terminal";
                key = "";
              }
              {
                type = "terminalfont";
                key = "";
              }
              {
                type = "version";
                key = "{icon}";
                format = "fastfetch v{version}";
              }
              {
                type = "command";
                key = "";
                text = "echo nvim $(nvim --version | head -1 | awk '{print $2}')";
              }
              "break"
              (sectionTitle "Hardware")
              {
                type = "cpu";
                key = "";
                format = "{name} ({cores-physical}C/{cores-logical}T) @ {freq-max}";
              }
              {
                type = "gpu";
                key = "";
                format = "{name} [{type}]";
              }
              {
                type = "display";
                key = "";
              }
              {
                type = "memory";
                key = "󰍛";
              }
              "break"
              colorDots
            ];
          };
        };
      };
    };
}
