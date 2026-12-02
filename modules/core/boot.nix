# Bootloader (UEFI systemd-boot), quiet Plymouth splash, and /tmp cleanup
{ ... }:

{
  boot = {
    plymouth.enable = true;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
    ];

    loader = {
      timeout = 2;
      systemd-boot = {
        enable = true;
        configurationLimit = 3;
      };
      efi.canTouchEfiVariables = true;
    };

    tmp.cleanOnBoot = true;
  };
}
