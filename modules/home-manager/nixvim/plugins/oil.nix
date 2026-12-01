{
  flake.modules.nixvim.default = {
    plugins = {
      oil = {
        enable = true;
        settings = {
          delete_to_trash = true;
          float = {
            padding = 10;
            max_width = 100;
            max_height = 0;
            border = "rounded";
            win_options = {
              winblend = 0;
            };
          };
          view_options = {
            show_hidden = true;
            # See https://www.lua.org/pil/11.5.html for sets
            is_always_hidden = ''
              function(name, _)
              	local hidden_files = {
              	  [".."] = true,
                	  [".ansible"] = true,
                	  [".direnv"] = true,
                	  [".quarto"] = true,
                	  [".git"] = true,
              	}
              	return hidden_files[name] == true
              end
            '';
          };
        };
      };
    };
    keymaps = [
      {
        key = "<leader>o";
        mode = "n";
        action = ":Oil --float <CR>";
      }
    ];
  };
}
