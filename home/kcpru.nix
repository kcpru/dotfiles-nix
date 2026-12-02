# Home Manager entry point for user kcpru
{ ... }:

{
  imports = [
    ./desktop
    ./programs
    ./packages.nix
  ];

  home = {
    username = "kcpru";
    homeDirectory = "/home/kcpru";
    stateVersion = "25.11";
  };
}
