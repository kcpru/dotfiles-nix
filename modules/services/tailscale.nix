# Tailscale mesh VPN (encrypted WireGuard access across devices)
{ ... }:

{
  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "client";
  };

  # Trust traffic arriving over the encrypted Tailscale interface
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
}

