# Custom cursor theme (ModernXP2) for X11, Wayland, Hyprland, and GTK apps
{ config, pkgs, ... }:

let
  modernXP2 = pkgs.runCommand "modernxp-cursor" { } ''
    mkdir -p $out/share/icons
    ln -s ${
      pkgs.fetchzip {
        url = "https://github.com/na0miluv/modernXP-cursor-theme/releases/download/final/ModernXP.tar.gz";
        hash = "sha256-0nH4gt6QALFqfOeTsyd5ump52MJ9b3Aq9oEOvEfqrOg=";
      }
    } $out/share/icons/ModernXP
    ln -s $out/share/icons/ModernXP $out/share/icons/ModernXP2
  '';
in
{
  home.pointerCursor = {
    enable = true;
    name = "ModernXP2";
    package = modernXP2;
    size = 32;
    gtk.enable = true;
    x11.enable = true;
  };

  home.sessionVariables = {
    XCURSOR_THEME = config.home.pointerCursor.name;
    XCURSOR_SIZE = toString config.home.pointerCursor.size;
    HYPRCURSOR_THEME = config.home.pointerCursor.name;
    HYPRCURSOR_SIZE = toString config.home.pointerCursor.size;
  };

  # Ensure GTK3/GTK4 apps pick up the cursor theme under Wayland/Hyprland
  dconf.settings."org/gnome/desktop/interface" = {
    cursor-theme = config.home.pointerCursor.name;
    cursor-size = config.home.pointerCursor.size;
  };
}
