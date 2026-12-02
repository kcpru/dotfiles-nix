# Caelestia desktop shell & CLI (used in Hyprland session)
{ ... }:

{
  programs.caelestia = {
    enable = true;
    # Launched via Hyprland exec-once so it does not auto-start in Plasma
    systemd.enable = false;
    cli = {
      enable = true;
      # Keep Stylix in charge of GTK themes instead of Caelestia overwriting gtk.css
      settings.theme.enableGtk = false;
    };

    settings.border = {
      thickness = 0;
      rounding = 0;
    };
  };

  xdg.configFile."caelestia/shell.json".force = true;
}
