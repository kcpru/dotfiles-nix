# System user accounts and login shell
{ pkgs, ... }:

{
  programs.zsh.enable = true;

  users.users.kcpru = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "docker"
      "vboxusers"
      "kvm"
    ];
  };
}
