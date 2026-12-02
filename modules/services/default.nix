# Background daemons and virtualisation services
{ ... }:

{
  imports = [
    ./docker.nix
    ./ssh.nix
    ./virtualbox.nix
  ];
}
