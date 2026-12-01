{
  flake.modules.nixvim.default = {
    plugins = {
      lualine = {
        enable = true;
      };
      lsp = {
        enable = true;
        inlayHints = true;
        servers = {
          # ansiblels = {
          #   enable = true;
          #   package = pkgs.callPackage ./ansible-language-server/package.nix { };
          #   config = {
          #     settings.ansible = {
          #       useFullyQualifiedCollectionNames = true;
          #     };
          #   };
          # };
          # ansiblels = {
          #   enable = true;
          #   package = pkgs.ansible-language-server;
          #   filetypes = [
          #     "yaml.ansible"
          #   ];
          # };

          lua_ls = {
            enable = true;
          };

          dockerls = {
            enable = true;
          };

          html = {
            enable = true;
          };

          just = {
            enable = true;
          };

          # R
          r_language_server = {
            enable = true;
            package = null;
          };
          air = {
            enable = true;
          };

          # bash
          bashls.enable = true;

          # Python
          ruff = {
            enable = true;
          };

          # toml
          taplo = {
            enable = true;
          };

          # typst
          tinymist = {
            enable = true;
            settings = {
              exportPdf = "onSave";
              formatterMode = "typstyle";
              formatterProseWrap = true;
              formatterPrintWidth = 80;
            };
          };

          # OpenTofu
          tofu_ls = {
            enable = true;
          };

          # yaml
          yamlls = {
            enable = true;
          };

          harper_ls = {
            enable = true;
          };

          # LaTeX
          texlab = {
            enable = true;
          };
        };
      };
    };

    lsp = {
      servers = {
        # nix
        nixd = {
          enable = true;
          config.settings.nixd =
            let
              flake = "(builtins.getFlake (builtins.toString ./.))";
              host = ''(builtins.replaceStrings [ "\n" ] [ "" ] (builtins.readFile "/etc/hostname"))'';
              hostConfig = "(builtins.getAttr ${host} ${flake}.nixosConfigurations)";
            in
            {
              formatting.command = [ "nixfmt" ];
              options = {
                nixos.expr = "${hostConfig}.options";
                home-manager.expr = "${hostConfig}.options.home-manager.users.type.getSubOptions []";
              };
            };
        };

        # typst
        tinymist = {
          enable = true;
          config = {
            exportPdf = "onSave";
            formatterMode = "typstyle";
            formatterProseWrap = true;
            formatterPrintWidth = 80;
          };
        };
      };
    };
  };
}
