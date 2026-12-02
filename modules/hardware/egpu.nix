# Automatic AMD eGPU priority for KDE Plasma 6 Wayland (KWin)
# - Creates stable /dev/dri/igpu and /dev/dri/egpu symlinks via udev.
# - Sets KWIN_DRM_DEVICES dynamically on every Plasma login so 4K eGPU output
#   renders directly on the eGPU without double-hopping frames across USB4.
# - Note: plug in eGPU before logging in, and log out before unplugging it.
{ ... }:

{
  services.udev.extraRules = ''
    # Framework 13 internal Radeon 760M iGPU (PCI device 0x15bf)
    SUBSYSTEM=="drm", ENV{DEVTYPE}=="drm_minor", KERNEL=="card*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu", ATTRS{device}=="0x15bf", SYMLINK+="dri/igpu"

    # External AMD eGPU over USB4/Thunderbolt (e.g. RX 6600 XT)
    SUBSYSTEM=="drm", ENV{DEVTYPE}=="drm_minor", KERNEL=="card*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu", ATTRS{device}!="0x15bf", SYMLINK+="dri/egpu"
  '';

  # Sourced by startplasma-wayland before starting plasma-kwin_wayland.service
  environment.etc."xdg/plasma-workspace/env/10-egpu.sh" = {
    mode = "0755";
    text = ''
      #!/bin/sh
      if [ -e /dev/dri/egpu ] && [ -e /dev/dri/igpu ]; then
        egpu="$(readlink -f /dev/dri/egpu)"
        igpu="$(readlink -f /dev/dri/igpu)"
        export KWIN_DRM_DEVICES="''${egpu}:''${igpu}"
      elif [ -e /dev/dri/igpu ]; then
        igpu="$(readlink -f /dev/dri/igpu)"
        export KWIN_DRM_DEVICES="''${igpu}"
      fi
    '';
  };
}

