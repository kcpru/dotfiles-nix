# Home Manager Stylix target overrides (keep custom configs conflict-free)
{ ... }:

{
  stylix.targets = {
    # Managed by nix4nvchad (home/programs/nvchad.nix)
    neovim.enable = false;
    # KDE Plasma 6 theming is handled by stylix.targets.kde (qt target only supports qtct)
    qt.enable = false;
    # Avoid unnecessary GNOME shell theme build
    gnome.enable = false;
    # programs.anki symlinks prefs21.db read-only and breaks AnkiWeb login persistence
    anki.enable = false;
  };

  # KDE's kde-gtk-config rewrites GTK rc/settings files on login; force-overwrite
  # them during Home Manager activation so .backup collisions never fail rebuilds.
  gtk.gtk2.force = true;
  xdg.configFile = {
    "gtk-3.0/settings.ini".force = true;
    "gtk-3.0/gtk.css".force = true;
    "gtk-4.0/settings.ini".force = true;
    "gtk-4.0/gtk.css".force = true;
  };
}
