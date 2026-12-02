# NetworkManager and firewall rules
{ ... }:

{
  networking.networkmanager = {
    enable = true;
    # Disable aggressive Wi-Fi powersaving (fixes lag/drops on AMD RZ616 / MT7922)
    wifi.powersave = false;
  };

  networking.firewall = {
    # Spotify local discovery
    allowedTCPPorts = [ 57621 ];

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
