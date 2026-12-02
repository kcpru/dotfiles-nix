# Declaratively configured user programs
{ ... }:

{
  imports = [
    ./alacritty.nix
    ./nvchad.nix
    ./shell.nix
    ./spicetify.nix
    ./syncthing.nix
    ./terminal-tools.nix
  ];
}
