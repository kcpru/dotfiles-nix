# System-wide Stylix theming (custom Material Deep Ocean #0f111a palette)
{ pkgs, ... }:

{
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.5;

    # Custom Base16 scheme mapped from your #0f111a Deep Ocean palette
    base16Scheme = {
      scheme = "Deep Ocean";
      author = "kcpru";
      base00 = "0f111a"; # background
      base01 = "1a1c25"; # color0 (lighter background / status bars)
      base02 = "252837"; # selection / highlight surface
      base03 = "3b3e4c"; # color8 (comments / subtle UI)
      base04 = "717cb4"; # dark foreground / secondary text
      base05 = "a6accd"; # foreground (default text)
      base06 = "d0d5ec"; # light foreground
      base07 = "ffffff"; # color15 (brightest text)
      base08 = "f07178"; # color1 (red)
      base09 = "ff8b92"; # color9 (bright red / accents)
      base0A = "ffcb6b"; # color3 (yellow)
      base0B = "c3e88d"; # color2 (green)
      base0C = "89ddff"; # color6 (cyan)
      base0D = "82aaff"; # color4 (blue)
      base0E = "c792ea"; # color5 (magenta)
      base0F = "ffe585"; # color11 (bright yellow / deprecated)
    };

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
      # Keep Spicetify managed by home/programs/spicetify.nix
      spicetify.enable = false;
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
