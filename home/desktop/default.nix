# Home Manager desktop modules (cursor, Hyprland configs, Caelestia shell, MIME defaults)
{ ... }:

{
  imports = [
    ./caelestia.nix
    ./cursor.nix
    ./hyprland.nix
    ./mime.nix
    ./plasma.nix
    ./stylix.nix
  ];
}
