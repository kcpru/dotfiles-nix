# Host configuration for framenix
{ ... }:

{
  imports = [
    ./hardware-configuration.nix

    # System modules
    ../../modules/core
    ../../modules/desktop
    ../../modules/hardware
    ../../modules/services
    ../../modules/gaming.nix
    ../../modules/packages.nix
  ];

  networking.hostName = "framenix";

  # Do not change after initial installation unless following NixOS upgrade notes
  system.stateVersion = "25.11";
}
