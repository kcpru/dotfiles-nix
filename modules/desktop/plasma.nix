# KDE Plasma 6 desktop environment and KDE integrations
{ lib, pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;

  programs.ssh.askPassword = lib.mkForce "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";
  programs.kdeconnect.enable = true;
}
