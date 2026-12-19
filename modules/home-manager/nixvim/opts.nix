{
  flake.modules.nixvim.default =
    { pkgs, ... }:
    {
      extraPackages = with pkgs; [
        fd # For the Snacks picker
        ripgrep # For the Snacks picker
        nixfmt
        luaPackages.tree-sitter-cli

        # LSPs
        air-formatter
        ansible
        ansible-language-server
        bash-language-server
        dockerfile-language-server
        harper
        just-lsp
        lua-language-server
        nixd
        oxfmt
        ruff
        taplo
        texlab
        tinymist
        tofu-ls
        vscode-langservers-extracted
        yaml-language-server

        # Linters
        actionlint
        ansible-lint
        codespell
        deadnix
        # hadolint # Currently broken (2026-12-02)
        htmlhint
        shellcheck
        statix
        stylelint
        tflint
        vale
        yamllint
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
        mapleader = " ";
        maplocalleader = " ";
      };
      opts = {
        termguicolors = true;
        shiftwidth = 4;
        expandtab = true;
        colorcolumn = "80";
        clipboard = "unnamedplus";
        ignorecase = true;
        smartcase = true;
        undofile = true; # Persist undo history across sessions
        scrolloff = 8; # Begin scrolling at 8 lines
        sidescrolloff = 8;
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
