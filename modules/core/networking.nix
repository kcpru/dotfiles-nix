# NetworkManager, systemd-resolved (DNS-over-TLS + DNSSEC), and firewall rules
{ ... }:

{
  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
    # Disable aggressive Wi-Fi powersaving (fixes lag/drops on AMD RZ616 / MT7922)
    wifi.powersave = false;
  };

  # Opportunistic DoT + allow-downgrade DNSSEC keeps captive portals working
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "allow-downgrade";
      DNSOverTLS = "opportunistic";
      FallbackDNS = [
        "1.1.1.1#cloudflare-dns.com"
        "9.9.9.9#dns.quad9.net"
      ];
    };
  };

  # LocalSend (AirDrop-like local Wi-Fi file sharing, opens TCP/UDP 53317)
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  networking.firewall = {
    # Spotify local discovery (57621) + Syncthing sync protocol (22000)
    allowedTCPPorts = [
      57621
      22000
    ];

    # Syncthing QUIC (22000) + local discovery broadcast (21027)
    allowedUDPPorts = [
      22000
      21027
    ];

    # KDE Connect
    allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    allowedUDPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
  };
}
