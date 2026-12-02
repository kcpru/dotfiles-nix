# System-wide Stylix theming (auto-generated Base16 palette from wallpaper)
{ pkgs, ... }:

{
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.5;

    # Change this image path and run `update` to regenerate colors across the whole system
    image = ../../config/hypr/wp.jpg;

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
    };

    targets = {
      # Avoid unnecessary GNOME theme builds (GNOME is uninstalled)
      gnome.enable = false;
      # Avoid overlaying gtksourceview4 (which forces a full source rebuild of Inkscape)
      gtksourceview.enable = false;
      # KDE Plasma 6 manages its own Qt platform theme
      qt.enable = false;
      # Custom HiDPI GRUB theme in modules/core/boot.nix uses Stylix colors at 32px
      grub.enable = false;
    };
  };
}
