{ ... }:

{
  programs.caelestia = {
    enable = true;
    # Start from Hyprland (exec-once) so it does not launch inside Plasma
    systemd.enable = false;
    cli.enable = true;
  };
}

