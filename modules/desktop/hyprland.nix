# Hyprland Wayland compositor (managed via UWSM) and hyprlock PAM service
{ ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # Ensure hyprlock has a valid PAM stack (fingerprint handled natively by hyprlock)
  security.pam.services.hyprlock.fprintAuth = false;
}
