{
  flake.modules.nixvim.default =
    { pkgs, ... }:
    {
      extraPackages = with pkgs; [
        fd # For the Snacks picker
        ripgrep # For the Snacks picker
        nixfmt
        luaPackages.tree-sitter-cli
      ];
      filetype = {
        pattern = {
          # javascript template files look better with javascript
          # parser
          ".*%.js%.j2" = "js";
          ".*/.github/workflows/.*%.ya?ml" = "yaml.ghaction";
          ".*/.forgejo/workflows/.*%.ya?ml" = "yaml.ghaction";
        };
      };
      globals = {
        coc_filetype_map = {
          "yaml.ansible" = "ansible";
        };
        mapleader = " ";
        maplocalleader = " ";
      };
      opts = {
        termguicolors = true;
        shiftwidth = 4;
        expandtab = true;
        colorcolumn = "80";
        clipboard = "unnamedplus";
        number = true;
        relativenumber = true;
        cursorline = true;
        spell = true;
        spelllang = "en_us";
        shell = "zsh";

        # Remove global status line to make split windows visibly separate
        laststatus = 3;

        # Disable the duplicated mode indication, leave only the powerline
        showmode = false;
      };
      diagnostic = {
        settings = {
          virtual_lines = {
            current_line = true;
          };
        };
      };
      colorschemes = {
        catppuccin = {
          enable = true;
          settings = {
            default_integrations = true;
            flavour = "mocha";

            # https://github.com/catppuccin/nvim/tree/main/lua/catppuccin/groups/integrations
            integrations = {
              blink_cmp = true;
              coc_nvim = true;
              diff_view = true;
              fzf = true;
              markview = true;
              neogit = true;
              noice = true;
              nvim_surround = true;
              snacks = true;
              treesitter_context = true;
              gitsigns = true;
              octo = true;
            };
            # Default color is barely visible for split windows
            custom_highlights = ''
              function(colors)
                return {
                  WinSeparator = { fg = colors.flamingo },
                }
              end
            '';
            term_colors = true;
            transparent_background = true;
          };
        };
      };
      extraConfigVim = ''
        syntax off "" Disable syntax highlighting, treesitter handles it
        set nowrap
      '';
    };
}
