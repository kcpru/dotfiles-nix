# Automatic AMD eGPU priority for KDE Plasma 6 (KWin) and Hyprland (UWSM)
# - Creates stable /dev/dri/igpu and /dev/dri/egpu symlinks via udev.
# - Sets KWIN_DRM_DEVICES / AQ_DRM_DEVICES dynamically on every login so 4K eGPU
#   output renders directly on the eGPU without double-hopping frames across USB4.
# - Note: plug in eGPU before logging in, and log out before unplugging it.
{ ... }:

let
  mkDrmEnvScript = varName: ''
    #!/bin/sh
    if [ -e /dev/dri/egpu ] && [ -e /dev/dri/igpu ]; then
      egpu="$(readlink -f /dev/dri/egpu)"
      igpu="$(readlink -f /dev/dri/igpu)"
      export ${varName}="''${egpu}:''${igpu}"
    elif [ -e /dev/dri/igpu ]; then
      igpu="$(readlink -f /dev/dri/igpu)"
      export ${varName}="''${igpu}"
    fi
  '';
in
{
  services.udev.extraRules = ''
    # Framework 13 internal Radeon 760M iGPU (PCI device 0x15bf)
    SUBSYSTEM=="drm", ENV{DEVTYPE}=="drm_minor", KERNEL=="card*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu", ATTRS{device}=="0x15bf", SYMLINK+="dri/igpu"

    # External AMD eGPU over USB4/Thunderbolt (e.g. RX 6600 XT)
    SUBSYSTEM=="drm", ENV{DEVTYPE}=="drm_minor", KERNEL=="card*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu", ATTRS{device}!="0x15bf", SYMLINK+="dri/egpu"
  '';

  # KDE Plasma 6 Wayland (sourced by startplasma-wayland before kwin_wayland)
  environment.etc."xdg/plasma-workspace/env/10-egpu.sh" = {
    mode = "0755";
    text = mkDrmEnvScript "KWIN_DRM_DEVICES";
  };

  # Hyprland via UWSM (sourced before Hyprland/Aquamarine starts)
  environment.etc."xdg/uwsm/env-hyprland" = {
    mode = "0644";
    text = mkDrmEnvScript "AQ_DRM_DEVICES";
  };
}
