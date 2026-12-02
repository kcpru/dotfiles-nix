# Core system-wide utilities and browser
{ pkgs, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    # Basic CLI tools (also available to root / recovery)
    vim
    git
    wget
    curl
    nixfmt

    # Hardware & virtual filesystem helpers
    brightnessctl
    gvfs
  ];
}
