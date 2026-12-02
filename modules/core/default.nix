# Core system modules (boot, locale, Nix settings, network, security, users)
{ ... }:

{
  imports = [
    ./boot.nix
    ./locale.nix
    ./nix.nix
    ./networking.nix
    ./performance.nix
    ./security.nix
    ./users.nix
  ];
}
