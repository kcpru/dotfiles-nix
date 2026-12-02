# Hardware support modules (audio, bluetooth, fingerprint, GPU, power, printing)
{ ... }:

{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./egpu.nix
    ./fingerprint.nix
    ./graphics.nix
    ./power.nix
    ./printing.nix
    ./thunderbolt.nix
  ];
}
