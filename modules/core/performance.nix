# Memory safety (zram + earlyoom), kernel sysctl tuning, journald limits, and ananicy-cpp
{ pkgs, ... }:

{
  # Compressed in-RAM swap (prevents OOM freezes without NVMe wear)
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Kernel tuning for zstd zram and TCP BBR congestion control
  boot.kernel.sysctl = {
    "vm.swappiness" = 100;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
    "vm.page-cluster" = 0;

    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };

  # Cap systemd journal disk usage
  services.journald.settings.Journal = {
    SystemMaxUse = "500M";
    RuntimeMaxUse = "100M";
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
