{
  flake.modules.nixvim.default = {
    plugins = {
      conform-nvim = {
        enable = true;
        settings = {
          # If auto-format is disable do not run formatting on save
          format_on_save = ''
            function(bufnr)
              if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                return
              end
              return { timeout_ms = 4500, lsp_fallback = true }, on_format
             end
          '';
          formatters_by_ft = {
            json = [ "prettier" ];
            python = [
              "black"
              "isort"
            ];
            quarto = [
              "prettier_notebook"
              "injected"
            ];
            css = [ "prettier" ];
            html = [ "prettier" ];
            jinja = [ "djlint" ];
            javascript = [ "prettier" ];
            rmd = [
              "injected"
              "prettier_notebook"
            ];
            markdown = [ "prettier" ];
            nix = [ "nixfmt" ];
            r = [ "air" ];
            sh = [ "shfmt" ];
            scss = [ "prettier" ];
            lua = [ "stylua" ];
            yaml = [ "prettier" ];
            "yaml.ansible" = [ "ansible-lint" ];
          };
          formatters = {
            prettier_notebook = {
              command = "prettier";
              args = [
                "--stdin-filepath"
                "$FILENAME"
                "--parser"
                "markdown"
                "--prose-wrap"
                "always"
                "--print-width"
                "80"
              ];
              stdin = true;
            };
            ansible-lint.append_args = [
              "--fix"
              "all"
            ];
          };
    plugins.conform-nvim = {
      enable = true;
      settings = {
        formatters_by_ft = {
          python = [
            "ruff_organize_imports"
            "ruff_format"
          ];
        };
      };
    };
    keymaps = [
      {
        # https://github.com/stevearc/conform.nvim/issues/192
        # Cheers ram-xv!
        mode = "n";
        key = "<leader>tf";
        action.__raw = ''
          function()
            if vim.b.disable_autoformat then
              vim.b.disable_autoformat = false
              vim.notify("Enabled autoformat for this buffer")
            else
              vim.b.disable_autoformat = true
              vim.notify("Disabled autoformat for this buffer")
            end
          end
        '';
      }
    ];
  };
}
