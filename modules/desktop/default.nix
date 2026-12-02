# Desktop environment stack (display manager, Hyprland, Plasma 6, portals, fonts)
{ pkgs, ... }:

{
  imports = [
    ./display-manager.nix
    ./firefox.nix
    ./hyprland.nix
    ./plasma.nix
    ./stylix.nix
  ];

  # X11 server & keyboard repeat rate
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
  };

  programs.dconf.enable = true;

  # Wayland defaults for Electron/Chromium apps & portal file dialogs
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    CHROMIUM_FLAGS = "--enable-features=WebRTCPipeWireCapturer";
    GTK_USE_PORTAL = "1";
  };

  # System fonts
  fonts.packages = with pkgs; [
    corefonts
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  # GTK schemas required by portals and GTK applications
  environment.systemPackages = with pkgs; [
    gtk3
    gsettings-desktop-schemas
  ];

  # XDG Desktop Portals (screen sharing via PipeWire + native file choosers)
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-hyprland
      pkgs.kdePackages.xdg-desktop-portal-kde
    ];
    config = {
      plasma.default = [
        "kde"
        "gtk"
      ];
      hyprland.default = [
        "hyprland"
        "gtk"
      ];
    };
  };
}
