# User applications and CLI utilities, grouped by category
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Terminals & Editors / IDEs ---
    kitty
    neovide
    vscode
    antigravity-ide-fhs
    android-studio

    # --- Development, Containers & Toolchains ---
    gcc
    nodejs
    python3
    python3Packages.pip
    android-tools
    distrobox

    # --- Browsers, Communication & Internet ---
    chromium
    discord
    webcord
    qbittorrent

    # --- Productivity, Notes & Office ---
    obsidian
    anki
    libreoffice-qt
    hunspell
    hunspellDicts.pl_PL
    hunspellDicts.en_US

    # --- Graphics, Photography & 3D / CAD ---
    gimp
    inkscape
    darktable
    gphoto2
    freecad
    orca-slicer

    # --- Media, Streaming & Recording ---
    vlc
    obs-studio
    stremio-linux-shell
    ffmpeg
    gifski
    wl-screenrec
    mpvpaper

    # --- Hyprland / Wayland Launchers & Utilities ---
    tofi
    wofi
    grim
    slurp
    wl-clipboard
    tesseract
    imagemagick
    zbar
    translate-shell
    zenity

    # --- CLI, System Monitoring & Terminal Fun ---
    nvtopPackages.amd
    tree
    tldr
    cbonsai
    cmatrix
  ];
}
