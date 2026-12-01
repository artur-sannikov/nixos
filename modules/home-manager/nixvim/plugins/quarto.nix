{
  flake.modules.nixvim.default = {
    # The Markdown treesitter parser is also used for Quarto/R Markdown.
    extraConfigLuaPre = ''
      vim.treesitter.language.register("markdown", { "quarto", "rmd" })
    '';
    plugins = {
      quarto = {
        enable = true;
        settings = {
          lspFeatures = {
            enabled = true;
            languages = [
              "r"
              "python"
              "html"
            ];
            chunks = "curly";
          };
          codeRunner = {
            # Use yarepl.nvim
            enabled = false;
          };
        };
      };
      otter = {
        enable = true;
      };
    };
  };
}
