# Bootloader configuration (UEFI systemd-boot) and /tmp cleanup
{ ... }:

{
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 3;
    };
    efi.canTouchEfiVariables = true;
  };

  boot.tmp.cleanOnBoot = true;
}
