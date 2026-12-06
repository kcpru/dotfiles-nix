# System-wide Stylix theming using Material Design 3 (matugen) generated from wallpaper
{ pkgs, ... }:

let
  wallpaper = ../../config/hypr/wp.jpg;

  # Material Design 3 scheme type:
  # - "scheme-tonal-spot" -> soft, balanced MD3 accent + tinted dark surfaces (recommended)
  # - "scheme-neutral"    -> even more muted / near-monochrome surfaces and accents
  matugenScheme = "scheme-tonal-spot";

  md3PaletteFile =
    pkgs.runCommand "stylix-md3-palette.json"
      {
        nativeBuildInputs = [
          pkgs.matugen
          pkgs.python3
        ];
      }
      ''
        matugen image \
          --dry-run \
          --mode dark \
          --type ${matugenScheme} \
          --source-color-index 0 \
          -j strip \
          ${wallpaper} > raw.json

        python3 - raw.json "$out" <<'EOF'
        import colorsys, json, sys

        with open(sys.argv[1]) as f:
            data = json.load(f)

        c = {k: v["dark"]["color"] for k, v in data["colors"].items()}

        def hex_to_hsl(h):
            r, g, b = (int(h[i:i+2], 16) / 255.0 for i in (0, 2, 4))
            hh, l, s = colorsys.rgb_to_hls(r, g, b)
            return hh, s, l

        def hsl_to_hex(h, s, l):
            r, g, b = colorsys.hls_to_rgb(h % 1.0, max(0.0, min(1.0, l)), max(0.0, min(1.0, s)))
            return f"{round(r*255):02x}{round(g*255):02x}{round(b*255):02x}"

        def mute(hex_col, sat_cap=0.38, l_min=0.70, l_max=0.80):
            h, s, l = hex_to_hsl(hex_col)
            return hsl_to_hex(h, min(s, sat_cap), max(l_min, min(l, l_max)))

        def harmonize(target_hue_deg, ref_hex, sat=0.34, light=0.75):
            ref_h, _, _ = hex_to_hsl(ref_hex)
            th = target_hue_deg / 360.0
            # Gently pull hue 12% toward wallpaper's primary hue for MD3 cohesion
            diff = ((ref_h - th + 0.5) % 1.0) - 0.5
            return hsl_to_hex(th + diff * 0.12, sat, light)

        primary = c["primary"]
        secondary = c["secondary"]
        tertiary = c["tertiary"]
        error = c["error"]

        palette = {
            "scheme": "Material Design 3",
            "author": "matugen",
            # True MD3 dark tonal surface hierarchy (subtle, cohesive, low-glare)
            "base00": c["surface"],                  # main dark background
            "base01": c["surface_container"],        # elevated surfaces (sidebars, panels, cards)
            "base02": c["surface_container_high"],   # selection / active items
            "base03": c["outline_variant"],          # subtle borders, comments
            "base04": c["outline"],                  # muted secondary text
            "base05": c["on_surface"],               # primary readable foreground
            "base06": c["on_surface"],               # light foreground
            "base07": "f5f2f7",                      # brightest highlight text
            # Muted MD3 accents & harmonized semantic terminal/syntax tones
            "base08": mute(error, sat_cap=0.45, l_min=0.72, l_max=0.78),      # red / error
            "base09": harmonize(28,  primary, sat=0.38, light=0.74),          # muted orange
            "base0A": harmonize(48,  primary, sat=0.35, light=0.76),          # muted yellow
            "base0B": harmonize(125, primary, sat=0.30, light=0.74),          # muted sage green
            "base0C": harmonize(185, primary, sat=0.32, light=0.75),          # muted cyan/teal
            "base0D": mute(primary, sat_cap=0.42, l_min=0.74, l_max=0.82),    # MD3 primary accent
            "base0E": mute(secondary, sat_cap=0.36, l_min=0.74, l_max=0.82),  # MD3 secondary accent
            "base0F": mute(tertiary, sat_cap=0.38, l_min=0.72, l_max=0.80),   # MD3 tertiary accent
        }

        with open(sys.argv[2], "w") as f:
            json.dump(palette, f, indent=2)
        EOF
      '';
in
let
  wallpaper = ../../config/hypr/wp.jpg;

  # Material Design 3 scheme type:
  # - "scheme-tonal-spot" -> soft, balanced MD3 accent + tinted dark surfaces (recommended)
  # - "scheme-neutral"    -> even more muted / near-monochrome surfaces and accents
  matugenScheme = "scheme-tonal-spot";

  md3PaletteFile =
    pkgs.runCommand "stylix-md3-palette.json"
      {
        nativeBuildInputs = [
          pkgs.matugen
          pkgs.python3
        ];
      }
      ''
        matugen image \
          --dry-run \
          --mode dark \
          --type ${matugenScheme} \
          --source-color-index 0 \
          -j strip \
          ${wallpaper} > raw.json

        python3 - raw.json "$out" <<'EOF'
        import colorsys, json, sys

        with open(sys.argv[1]) as f:
            data = json.load(f)

        c = {k: v["dark"]["color"] for k, v in data["colors"].items()}

        def hex_to_hsl(h):
            r, g, b = (int(h[i:i+2], 16) / 255.0 for i in (0, 2, 4))
            hh, l, s = colorsys.rgb_to_hls(r, g, b)
            return hh, s, l

        def hsl_to_hex(h, s, l):
            r, g, b = colorsys.hls_to_rgb(h % 1.0, max(0.0, min(1.0, l)), max(0.0, min(1.0, s)))
            return f"{round(r*255):02x}{round(g*255):02x}{round(b*255):02x}"

        def mute(hex_col, sat_cap=0.38, l_min=0.70, l_max=0.80):
            h, s, l = hex_to_hsl(hex_col)
            return hsl_to_hex(h, min(s, sat_cap), max(l_min, min(l, l_max)))

        def harmonize(target_hue_deg, ref_hex, sat=0.34, light=0.75):
            ref_h, _, _ = hex_to_hsl(ref_hex)
            th = target_hue_deg / 360.0
            # Gently pull hue 12% toward wallpaper's primary hue for MD3 cohesion
            diff = ((ref_h - th + 0.5) % 1.0) - 0.5
            return hsl_to_hex(th + diff * 0.12, sat, light)

        primary = c["primary"]
        secondary = c["secondary"]
        tertiary = c["tertiary"]
        error = c["error"]

        palette = {
            "scheme": "Material Design 3",
            "author": "matugen",
            # True MD3 dark tonal surface hierarchy (subtle, cohesive, low-glare)
            "base00": c["surface"],                  # main dark background
            "base01": c["surface_container"],        # elevated surfaces (sidebars, panels, cards)
            "base02": c["surface_container_high"],   # selection / active items
            "base03": c["outline_variant"],          # subtle borders, comments
            "base04": c["outline"],                  # muted secondary text
            "base05": c["on_surface"],               # primary readable foreground
            "base06": c["on_surface"],               # light foreground
            "base07": "f5f2f7",                      # brightest highlight text
            # Muted MD3 accents & harmonized semantic terminal/syntax tones
            "base08": mute(error, sat_cap=0.45, l_min=0.72, l_max=0.78),      # red / error
            "base09": harmonize(28,  primary, sat=0.38, light=0.74),          # muted orange
            "base0A": harmonize(48,  primary, sat=0.35, light=0.76),          # muted yellow
            "base0B": harmonize(125, primary, sat=0.30, light=0.74),          # muted sage green
            "base0C": harmonize(185, primary, sat=0.32, light=0.75),          # muted cyan/teal
            "base0D": mute(primary, sat_cap=0.42, l_min=0.74, l_max=0.82),    # MD3 primary accent
            "base0E": mute(secondary, sat_cap=0.36, l_min=0.74, l_max=0.82),  # MD3 secondary accent
            "base0F": mute(tertiary, sat_cap=0.38, l_min=0.72, l_max=0.80),   # MD3 tertiary accent
        }

        with open(sys.argv[2], "w") as f:
            json.dump(palette, f, indent=2)
        EOF
      '';
in
{
  stylix = {
    enable = true;
    polarity = "dark";
    opacity.terminal = 0.5;

    image = wallpaper;
    base16Scheme = builtins.fromJSON (builtins.readFile md3PaletteFile);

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
