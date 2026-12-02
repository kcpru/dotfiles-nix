# Bootloader configuration (UEFI systemd-boot)
{ ... }:

{
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 3;
    };
    efi.canTouchEfiVariables = true;
  };
}
