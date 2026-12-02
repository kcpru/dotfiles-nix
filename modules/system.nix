{
  config,
  lib,
  pkgs,
  ...
}:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 3;

  hardware.bluetooth.enable = true;

  time.timeZone = "Europe/Warsaw";

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.android_sdk.accept_license = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    kitty
    git
    android-studio
    orca-slicer
    lutris
    obs-studio
    winetricks
    wineWowPackages.stable
    dxvk
    vkd3d
    vulkan-tools
    gamemode
    mangohud
    antigravity-fhs
    libreoffice-qt
    hunspell
    hunspellDicts.pl_PL
    hunspellDicts.en_US
    discord
    webcord
    python3
    python3Packages.pip
    nixfmt-rfc-style
    brightnessctl
    gvfs
    android-tools
    zenity
    gtk3
    gsettings-desktop-schemas
    grim
    slurp
    wl-clipboard
    tesseract
    imagemagick
    zbar
    curl
    translate-shell
    wl-screenrec
    ffmpeg
    gifski
    mpvpaper
    stremio-linux-shell
    gnome-network-displays
    qbittorrent
    freecad
  ];

  environment.sessionVariables = {
    # Prefer native Wayland for Chromium/Electron apps
    NIXOS_OZONE_WL = "1";
    # Helps with Chromium WebRTC capture through PipeWire (Teams in Chromium)
    CHROMIUM_FLAGS = "--enable-features=WebRTCPipeWireCapturer";
    GTK_USE_PORTAL = "1";

    XKB_DEFAULT_LAYOUT = "pl";
    XKB_DEFAULT_VARIANT = "";
  };

  console.keyMap = "pl2";

  fonts.packages = with pkgs; [
    corefonts
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.firefox.enable = true;
  programs.dconf.enable = true;
  programs.kdeconnect = {
    enable = true;
  };
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
  programs.zsh.enable = true;

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
}
