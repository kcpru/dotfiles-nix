# Hyprland & Tofi user configuration files
{ ... }:

{
  # Hyprland session lifecycle is managed by UWSM at the system level
  wayland.windowManager.hyprland.systemd.enable = false;

  home.file = {
    ".config/hypr".source = ../../config/hypr;
    ".config/tofi".source = ../../config/tofi;
  };
}
