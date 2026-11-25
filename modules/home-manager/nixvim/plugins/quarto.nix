{
  flake.modules.nixvim.default = {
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
