# Gaming stack (Steam, Gamescope, Wine/Proton helpers, Lutris, MangoHud)
{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamescope.enable = true;
  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    lutris
    winetricks
    wineWow64Packages.stable
    dxvk
    vkd3d
    vulkan-tools
    mangohud
    protonup-qt
  ];
}
