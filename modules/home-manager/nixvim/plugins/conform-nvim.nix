{
  flake.modules.nixvim.default = {
    plugins.conform-nvim = {
      enable = true;
      settings = {
        formatters_by_ft = {
          python = [
            "ruff_organize_imports"
            "ruff_format"
          ];
          r = [ "air" ];
          quarto = [ "injected" ];
          rmd = [ "injected" ];
        };
        format_on_save = ''
          function(bufnr)
            if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
              return
            end

            local ft = vim.bo[bufnr].filetype
            if ft == "quarto" or ft == "rmd" then
              return { lsp_format = "never", timeout_ms = 4500 }
            end
          end
        '';
      };
    };
  };
}
