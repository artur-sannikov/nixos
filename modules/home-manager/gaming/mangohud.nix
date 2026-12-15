{
  flake.modules.homeManager.gaming = {
    programs = {
      mangohud = {
        enable = true;
        settings = {
          # Layout
          position = "top-left";
          round_corners = 8;

          # Metrics
          fps = true;
          frame_timing = true;
          gpu_stats = true;
          gpu_temp = true;
          cpu_stats = true;
          cpu_temp = true;
          ram = true;
          vram = true;
        };
      };
    };
  };
}
