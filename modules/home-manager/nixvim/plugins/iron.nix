{
  flake.modules.nixvim.default = {
    plugins = {
      iron = {
        enable = true;
        luaConfig.post = ''
          require("iron.core").setup({
            config = {
              scratch_repl = true,

              repl_definition = {
                python = {
                  command = { "python" },
                },
                r = {
                  command = { "R" },
                },
                julia = {
                  command = { "julia" },
                },
              },

              repl_open_cmd = require("iron.view").bottom(40),
            },

            key_maps = {
              visual_send = "<leader>sc",
              send_line = "<leader>sl",
              send_file = "<leader>sf",
              toggle_repl = "<leader>rr",
            },
          })
        '';
      };
    };
  };
}
