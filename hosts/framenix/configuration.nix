{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system.nix
    ../../modules/networking.nix
    ../../modules/users.nix
    ../../modules/desktop.nix
    ../../modules/services.nix
    ../../modules/security.nix
  ];

  networking.hostName = "framenix";

  system.stateVersion = "25.11"; # Did you read the comment?
}
