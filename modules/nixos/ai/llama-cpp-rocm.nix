{
  flake.modules.nixos.llama-rocm = { pkgs, ... }: {
    services = {
      llama-cpp = {
        enable = true;
        package = pkgs.llama-cpp-rocm;
        settings = {
          n-gpu-layers = 999;
          models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
            "qwen3.6-27b" = {
              hf-repo = "unsloth/Qwen3.6-27B-GGUF";
              hf-file = "Qwen3.6-27B-Q4_K_M.gguf";
              alias = "qwen3.6-27b";
              temp = "1.0";
              top-p = "0.95";
              top-k = "20";
              min-p = "0.0";
              presence-penalty = "0.0";
              repeat-penalty = "1.0";
            };
          };
        };
      };
    };
    environment.systemPackages = [ pkgs.llama-cpp-rocm ];
  };
}
