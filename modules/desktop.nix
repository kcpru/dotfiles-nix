{ pkgs, ... }:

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

  # Only GNOME Shell (no full GNOME app suite)
  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;
  services.gnome.games.enable = false;
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-user-docs
  ];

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

  # Wayland screen sharing (Chromium/Teams) via PipeWire + xdg-desktop-portal
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gnome
    ];
    config.gnome.default = [
      "gnome"
      "gtk"
    ];
    config.hyprland.default = [
      "hyprland"
      "gtk"
    ];
  };
}
