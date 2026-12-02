{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovide
    gcc
    nodejs
    anki
    wofi
    tofi
    cbonsai
    tldr
    #quickshell
    vscode
    inkscape
    chromium
    gimp
    gphoto2
    nautilus
    darktable
    obsidian
    vlc
  ];
}
