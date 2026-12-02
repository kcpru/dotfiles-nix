# Memory safety (zram + earlyoom) and desktop responsiveness (ananicy-cpp)
{ pkgs, ... }:

{
  # Compressed in-RAM swap (prevents OOM freezes without NVMe wear)
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Proactively terminate runaway processes before the desktop freezes
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 10;
  };

  # Automatically deprioritize heavy background builds (nix, compilers, ffmpeg)
  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
  };
}

