# Hyprland Wayland compositor (managed via UWSM)
{ ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
}
