# Caelestia desktop shell & CLI (used in Hyprland session)
{ ... }:

{
  programs.caelestia = {
    enable = true;
    # Launched via Hyprland exec-once so it does not auto-start in Plasma
    systemd.enable = false;
    cli.enable = true;
  };
}
