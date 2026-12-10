# Sunshine game & desktop streaming host for Moonlight (LAN + Tailscale)
{ ... }:

{
  services.sunshine = {
    enable = true;
    autoStart = true;
    # Required on Wayland (Hyprland & Plasma 6) for DRM/KMS screen capture
    capSysAdmin = true;
    # Open LAN ports (Tailscale traffic is already trusted via tailscale0)
    openFirewall = true;
  };
}

