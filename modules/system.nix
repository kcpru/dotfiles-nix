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
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "spotify"
      "vscode"
      "obsidian"
      "steam"
      "steam-original"
      "steam-unwrapped"
      "steam-run"
      "discord"
      "virtualbox"
      "virtualbox-extpack"
      "samsung-unified-linux-driver"
      "libfprint-2-tod1-goodix"
    ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    kitty
    git
    discord
    webcord
    python3
    python3Packages.pip
    nixfmt-rfc-style
    brightnessctl
    gvfs
  ];

  environment.sessionVariables = {
    # Prefer native Wayland for Chromium/Electron apps
    NIXOS_OZONE_WL = "1";
    # Helps with Chromium WebRTC capture through PipeWire (Teams in Chromium)
    CHROMIUM_FLAGS = "--enable-features=WebRTCPipeWireCapturer";

    XKB_DEFAULT_LAYOUT = "pl";
    XKB_DEFAULT_VARIANT = "";
  };

  console.keyMap = "pl2";

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.firefox.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
  programs.zsh.enable = true;

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

  hardware.opengl.enable = true;
  hardware.opengl.driSupport32Bit = true;
}
