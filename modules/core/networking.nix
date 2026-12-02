# NetworkManager and firewall rules
{ ... }:

{
  networking.networkmanager.enable = true;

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
