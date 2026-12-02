# Bootloader (UEFI GRUB with minimalist HiDPI Stylix-synced theme), Plymouth, and /tmp cleanup
{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (config.lib.stylix) pixel;
  c = config.lib.stylix.colors.withHashtag;

  fontFile = "${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-Regular.ttf";
  fontBoldFile = "${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-Bold.ttf";

  mkGrubFont =
    {
      name,
      file,
      size,
      bold ? false,
    }:
    pkgs.runCommand "grub-font-${name}-${toString size}.pf2" { } ''
      ${lib.getExe' pkgs.grub2 "grub-mkfont"} \
        ${lib.optionalString bold "--bold"} \
        --name="${name}" \
        --size=${toString size} \
        --output="$out" \
        "${file}"
    '';

  menuFont = mkGrubFont {
    name = "FramenixMono";
    file = fontFile;
    size = 32;
  };

  titleFont = mkGrubFont {
    name = "FramenixTitle";
    file = fontBoldFile;
    size = 44;
    bold = true;
  };

  smallFont = mkGrubFont {
    name = "FramenixSmall";
    file = fontFile;
    size = 22;
  };

  grubTheme =
    pkgs.runCommand "framenix-grub-theme"
      {
        themeTxt = ''
          desktop-image: "background.png"
          desktop-color: "${c.base00}"
          title-text: ""

          terminal-font: "FramenixSmall Regular 22"
          terminal-left: "10%"
          terminal-top: "15%"
          terminal-width: "80%"
          terminal-height: "70%"

          + label {
            left = 15%
            top = 12%
            width = 70%
            align = "left"
            text = "framenix"
            font = "FramenixTitle Bold 44"
            color = "${c.base0D}"
          }

          + boot_menu {
            left = 15%
            top = 22%
            width = 70%
            height = 56%

            menu_pixmap_style = "menu_*.png"
            item_font = "FramenixMono Regular 32"
            item_color = "${c.base05}"
            selected_item_font = "FramenixMono Regular 32"
            selected_item_color = "${c.base00}"
            selected_item_pixmap_style = "select_*.png"

            item_height = 58
            item_padding = 20
            item_spacing = 10
            item_icon_space = 0
            icon_width = 0
            icon_height = 0
            scrollbar = false
          }

          + progress_bar {
            id = "__timeout__"
            left = 15%
            top = 83%
            width = 70%
            height = 8
            show_text = false
            border_color = "${c.base01}"
            bg_color = "${c.base01}"
            fg_color = "${c.base0D}"
          }

          + label {
            left = 15%
            top = 87%
            width = 70%
            align = "left"
            text = "↑/↓ select   Enter boot   E edit   C console"
            font = "FramenixSmall Regular 22"
            color = "${c.base03}"
          }
        '';
        passAsFile = [ "themeTxt" ];
      }
      ''
        mkdir -p "$out"
        cp "$themeTxtPath" "$out/theme.txt"
        cp "${pixel "base00"}" "$out/background.png"
        cp "${pixel "base01"}" "$out/menu_c.png"
        cp "${pixel "base0D"}" "$out/select_c.png"
        cp "${menuFont}" "$out/menu.pf2"
        cp "${titleFont}" "$out/title.pf2"
        cp "${smallFont}" "$out/small.pf2"
      '';
in
{
  boot = {
    plymouth.enable = true;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
    ];

    loader = {
      timeout = 5;
      systemd-boot.enable = false;
      efi.canTouchEfiVariables = true;

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        configurationLimit = 5;
        useOSProber = false;
        backgroundColor = c.base00;
        splashImage = null;
        font = "${menuFont}";
        theme = grubTheme;
      };
    };

    tmp.cleanOnBoot = true;
  };
}
