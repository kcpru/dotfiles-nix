# Background daemons and virtualisation services
{ ... }:

{
  imports = [
    ./docker.nix
    ./ssh.nix
    ./sunshine.nix
    ./tailscale.nix
    ./virtualbox.nix
  ];
}
