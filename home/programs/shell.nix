# Interactive shell (Zsh + Oh-My-Zsh + Starship), Git + Delta, direnv, fzf, zoxide
{ lib, pkgs, ... }:

let
  zshCompletions = pkgs.fetchFromGitHub {
    owner = "zsh-users";
    repo = "zsh-completions";
    rev = "master";
    sha256 = "sha256-BcCUgFiMPLYIlr57FbLIIaSgE5y0z3s3v2piUx0taXo=";
  };
in
{
  home.file.".zsh/plugins/zsh-completions".source = zshCompletions;

  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "Casper Locksmith";
          email = "kcpru@proton.me";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
      };
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
      # Let Atuin own Ctrl+R while fzf keeps Ctrl+T (files) and Alt+C (cd)
      historyWidget.command = "";
    };

    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    eza.enable = true;
    bat.enable = true;

    starship = {
      enable = true;
      enableZshIntegration = true;
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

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

      shellAliases = {
        # NixOS / Flake shortcuts
        edit = "sudo -e";
        update = "nh os switch ~/framenix";
        preview = "nh os test ~/framenix";
        check = "nix eval --raw ~/framenix#nixosConfigurations.framenix.config.system.build.toplevel.drvPath && echo";
        fmt = "nix fmt ~/framenix";

        # Modern replacements (eza / bat)
        ls = "eza";
        l = "eza -lbF --git";
        ll = "eza -lbGF --git";
        llm = "eza -lbGd --git --sort=modified";
        la = "eza -lbhHigUmuSa --time-style=long-iso --git --color-scale";
        lx = "eza -lbhHigUmuSa@ --time-style=long-iso --git --color-scale";
        lS = "eza -1";
        lt = "eza --tree --level=2";
        cat = "bat --style=plain";
      };

      history = {
        size = 10000;
        ignoreAllDups = true;
        path = "$HOME/.zsh_history";
        ignorePatterns = [
          "rm *"
          "pkill *"
          "cp *"
        ];
      };
    };
  };
}
