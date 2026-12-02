# Home Manager desktop modules (cursor, Hyprland configs, Caelestia shell)
{ ... }:

{
  imports = [
    ./caelestia.nix
    ./cursor.nix
    ./hyprland.nix
    ./plasma.nix
    ./stylix.nix
  ];
}
