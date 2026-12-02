# Alacritty terminal emulator (colors, font, and opacity are synced from Stylix)
{ ... }:

{
  programs.alacritty = {
    enable = true;

    settings.window.padding = {
      x = 15;
      y = 15;
    };
  };
}
