# User applications and CLI utilities, grouped by category
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Terminals & Editors / IDEs ---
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
    lazydocker
    gh
    xh

    # --- Browsers, Communication & Internet ---
    chromium
    discord
    telegram-desktop
    webcord
    qbittorrent

    # --- Productivity, Security & Office ---
    bitwarden-desktop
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
    kdePackages.kdenlive
    stremio-linux-shell
    imv
    ffmpeg
    gifski
    wl-screenrec
    mpvpaper

    # --- Hyprland / Wayland Launchers & Utilities ---
    tofi
    grim
    slurp
    satty
    wl-clipboard
    tesseract
    imagemagick
    zbar
    translate-shell
    zenity

    # --- CLI, System Monitoring & Terminal Fun ---
    nvtopPackages.amd
    ripgrep
    dust
    tree
    tldr
    cbonsai
    cmatrix
  ];
}
