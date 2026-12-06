# Background daemons and virtualisation services
{ ... }:

{
  imports = [
    ./docker.nix
    ./ssh.nix
    ./tailscale.nix
    ./virtualbox.nix
  ];
}
