{
  flake.modules.homeManager.cli =
    let
      esc = builtins.fromJSON ''"\u001b"'';

      keyColor = "34";
      sectionTitleColor = "bold_blue";

      colorDots = "${esc}[90m  ${esc}[31m  ${esc}[32m  ${esc}[33m  ${esc}[34m  ${esc}[35m  ${esc}[36m  ${esc}[37m";

      colorDotsModule = {
        type = "custom";
        format = colorDots;
      };

      sectionHeader = title: {
        type = "custom";
        format = "{#90}┌{$1} {#${sectionTitleColor}}${title}{#90} {$1}{$1}┐{#}";
      };

      sectionFooter = {
        type = "custom";
        format = "{#90}└{$1}────────────────────────{$1}┘{#}";
      };

      section = title: entries: [
        (sectionHeader title)
      ] ++ entries ++ [ sectionFooter ];
    in
    {
      programs = {
        fastfetch = {
          enable = true;
          settings = {
            "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";

            display = {
              separator = " ";
              constants = [ "──────────────" ];
              color.keys = keyColor;
            };

            modules =
              [
                colorDotsModule
                "break"
              ]
              ++ section "Software" [
                {
                  type = "os";
                  key = " ";
                }
                {
                  type = "kernel";
                  key = " ";
                }
                {
                  type = "de";
                  key = " ";
                }
                {
                  type = "wm";
                  key = " ";
                }
                {
                  type = "shell";
                  key = " ";
                }
                {
                  type = "terminal";
                  key = " ";
                }
                {
                  type = "terminalfont";
                  key = " ";
                }
                {
                  type = "version";
                  key = "{icon} ";
                  format = "fastfetch v{version}";
                }
                {
                  type = "command";
                  key = " ";
                  text = "echo nvim $(nvim --version | head -1 | awk '{print $2}')";
                }
                {
                  type = "icons";
                  key = " ";
                  format = "{icons1}";
                }
              ]
              ++ section "Hardware" [
                {
                  type = "cpu";
                  key = " ";
                  format = "{name} ({cores-physical}C/{cores-logical}T) @ {freq-max}";
                }
                {
                  type = "gpu";
                  key = " ";
                  format = "{name} [{type}]";
                }
                {
                  type = "display";
                  key = " ";
                }
                {
                  type = "memory";
                  key = "󰍛 ";
                }
                {
                  type = "disk";
                  key = " ";
                }
              ]
              ++ [
                "break"
                colorDotsModule
                "break"
              ];
          };
        };
      };
    };
}
