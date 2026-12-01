{
  flake.modules.nixvim.default = {
    plugins.lsp.servers.oxfmt = {
      enable = true;
      filetypes = [
        "javascript"
        "javascriptreact"
        "typescript"
        "typescriptreact"
        "json"
        "jsonc"
        "json5"
        "yaml"
        "html"
        "vue"
        "handlebars"
        "css"
        "scss"
        "less"
        "graphql"
        "markdown"
        "quarto"
        "rmd"
        "svelte"
        "astro"
      ];
      extraOptions = {
        # Oxfmt understands Markdown, not the Quarto/R Markdown filetypes.
        # Send those buffers as Markdown to the server.
        get_language_id.__raw = ''
          function(_, filetype)
            if filetype == "quarto" or filetype == "rmd" then
              return "markdown"
            end

            return filetype
          end
        '';
        root_dir.__raw = ''
          function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, {
              ".git",
              ".oxfmtrc.json",
              ".oxfmtrc.jsonc",
              "oxfmt.config.ts",
              "package.json",
            })

            on_dir(root or vim.fn.getcwd())
          end
        '';
      };
    };
  };
}
