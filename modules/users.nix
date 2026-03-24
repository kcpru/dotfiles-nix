{ pkgs, ... }:

{
  users.users.kcpru = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
      "vboxusers"
      "kvm"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      tree
      cmatrix
      quickshell
    ];
  };
}
