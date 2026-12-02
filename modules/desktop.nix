{ lib, pkgs, ... }:

{
  services.displayManager.ly = {
    enable = false;
    settings = {
      clear_password = true;
      vi_mode = true;
      bigclock = "en";

      full_color = true;
      fg = "0x00D8DEE9";
      bg = "0x000F111A";

      animation = "matrix";
    };
  };

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.displayManager.sddm.enable = false;
  services.desktopManager.plasma6.enable = true;

  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;

    # Configure keymap in X11
    xkb = {
      layout = "pl";
      variant = "";
    };
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  programs.gamescope = {
    enable = true;
  };

  programs.ssh.askPassword = lib.mkForce "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";

  # Wayland screen sharing (Chromium/Teams) via PipeWire + xdg-desktop-portal
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-hyprland
      pkgs.kdePackages.xdg-desktop-portal-kde
      pkgs.xdg-desktop-portal-gnome
    ];
    config.gnome.default = [
      "gnome"
      "gtk"
    ];
    config.plasma.default = [
      "kde"
      "gtk"
    ];
    config.hyprland.default = [
      "hyprland"
      "gtk"
    ];
  };
}
