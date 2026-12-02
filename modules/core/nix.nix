# Nix daemon features, nh helper, nix-ld compatibility, and nixpkgs policies
{ pkgs, ... }:

{
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  nixpkgs.config = {
    allowUnfree = true;
    android_sdk.accept_license = true;
  };

  # Better NixOS rebuilds (diff + nom progress) and scheduled garbage collection
  programs.nh = {
    enable = true;
    flake = "/home/kcpru/framenix";
    clean = {
      enable = true;
      extraArgs = "--keep-since 14d --keep 5";
    };
  };

  # Run unpatched dynamically linked binaries (Android Studio, VS Code extensions, npm/pip tools)
  programs.nix-ld.enable = true;

  # Pre-built nixpkgs file index + `, <cmd>` runner (`nix-index-database`)
  programs.nix-index-database.comma.enable = true;

  environment.systemPackages = with pkgs; [
    nix-output-monitor
  ];
}
