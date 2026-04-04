{
  config,
  pkgs,
  ...
}:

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
  home.username = "kcpru";
  home.homeDirectory = "/home/kcpru";
  home.stateVersion = "25.11";

  home.pointerCursor = {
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

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      cursor-theme = config.home.pointerCursor.name;
      cursor-size = config.home.pointerCursor.size;
    };
  };

  wayland.windowManager.hyprland.systemd.enable = false;
}
