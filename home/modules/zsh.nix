{ lib, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
    };

    plugins = [
      {
        name = "vi-mode";
        src = pkgs.zsh-vi-mode;
        file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
      }
      {
        name = "zsh-z";
        src = pkgs.fetchFromGitHub {
          owner = "agkozak";
          repo = "zsh-z";
          rev = "master";
          sha256 = "sha256-C79eSOaWNHSJiUGmHzu9d0zO0NdW+dktK21a2niPZm0=";
        };
      }
      {
        name = "zsh-you-should-use";
        src = pkgs.fetchFromGitHub {
          owner = "MichaelAquilina";
          repo = "zsh-you-should-use";
          rev = "master";
          sha256 = "sha256-u3abhv9ewq3m4QsnsxT017xdlPm3dYq5dqHNmQhhcpI=";
        };
      }
    ];

    initContent = lib.mkOrder 500 ''
      fpath+=$HOME/.zsh/plugins/zsh-completions/src
    '';

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      edit = "sudo -e";
      update = "sudo nixos-rebuild switch --flake ~/framenix#framenix";
      preview = "sudo nixos-rebuild test --flake ~/framenix#framenix";
      check = "nix flake check ~/framenix";

      ls = "eza"; # ls
      l = "eza -lbF --git"; # list, size, type, git
      ll = "eza -lbGF --git"; # long list
      llm = "eza -lbGd --git --sort=modified"; # long list, modified date sort
      la = "eza -lbhHigUmuSa --time-style=long-iso --git --color-scale"; # all list
      lx = "eza -lbhHigUmuSa@ --time-style=long-iso --git --color-scale"; # all + extended list
      lS = "eza -1"; # one column, just names
      lt = "eza --tree --level=2"; # tree

      cat = "bat --style=plain";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";
    history.ignorePatterns = [
      "rm *"
      "pkill *"
      "cp *"
    ];
  };
}
