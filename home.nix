{
  config,
  pkgs,
  lib,
  spicetify-nix,
  ...
}:

let
  zshCompletions = pkgs.fetchFromGitHub {
    owner = "zsh-users";
    repo = "zsh-completions";
    rev = "master";
    sha256 = "sha256-BcCUgFiMPLYIlr57FbLIIaSgE5y0z3s3v2piUx0taXo=";
  };
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.system};
  modernXP2 = pkgs.runCommand "modernxp-cursor" { } ''
    mkdir -p $out/share/icons
    ln -s ${
      pkgs.fetchzip {
        url = "https://github.com/na0miluv/modernXP-cursor-theme/releases/download/final/ModernXP.tar.gz";
        hash = "sha256-0nH4gt6QALFqfOeTsyd5ump52MJ9b3Aq9oEOvEfqrOg=";
      }
    } $out/share/icons/ModernXP
  '';
in
{
  home.username = "kcpru";
  home.homeDirectory = "/home/kcpru";
  home.stateVersion = "25.11";

  home.pointerCursor = {
    name = "ModernXP2";
    package = modernXP2;
    size = 32;
    gtk.enable = true;
    x11.enable = true;
  };

  wayland.windowManager.hyprland.systemd.enable = false;
  wayland.windowManager.hyprland.settings.exec-once = [
    "gsettings set org.gnome.desktop.interface cursor-theme '${config.home.pointerCursor.name}'"
    "gsettings set org.gnome.desktop.interface cursor-size ${toString config.home.pointerCursor.size}"
  ];

  #programs.dms-shell = {
  #  enable = true;

  #  systemd = {
  #    enable = true;
  #    restartIfChanged = true;
  #  };

  #  enableSystemMonitoring = true;
  #  enableVPN = false;
  #  enableDynamicTheming = true;
  #  enableAudioWavelength = false;
  #  enableCalendarEvents = false;
  #};
  programs = {
    git.enable = true;
    eza.enable = true;
    bat.enable = true;
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };
  programs.spicetify = {
    enable = true;

    #  enabledExtensions = with spicePkgs.extensions; [
    #    #adblockify
    #    #hidePodcasts
    #    #shuffle
    #  ];
    theme = spicePkgs.themes.catppuccin;
    colorScheme = "mocha";
  };

  home.file.".config/hypr".source = ./config/hypr;
  home.file.".config/tofi".source = ./config/tofi;
  # home.file.".config/nvim".source = ./config/nvchad;
  home.file.".zsh/plugins/zsh-completions".source = zshCompletions;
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
      check = "nix flake check ~/nixos-dotfiles";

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

  home.packages = with pkgs; [
    neovide
    gcc
    nodejs
    anki
    wofi
    tofi
    cbonsai
    tldr
    #quickshell
    vscode
    chromium
    gimp
    gphoto2
    nautilus
    darktable
  ];

  programs.nvchad = {
    enable = true;

    extraPackages = with pkgs; [
      ripgrep
      fd
      tree-sitter
      git

      nodePackages.typescript-language-server
      nodePackages.vscode-langservers-extracted
      nil
      nixpkgs-fmt
      lua-language-server
      stylua
    ];

    hm-activation = true;

    backup = false;

    chadrcConfig = ''
      local M = {}

      M.base46 = {
        theme = "kanagawa",
        transparency = true,
      }

      return M
    '';

    extraConfig = ''
      vim.o.relativenumber = true

      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
        local hl = vim.api.nvim_set_hl
        hl(0, "Normal",      { bg = "none" })
        hl(0, "NormalNC",    { bg = "none" })
        hl(0, "SignColumn",  { bg = "none" })
        hl(0, "LineNr",      { bg = "none" })
        hl(0, "FoldColumn",  { bg = "none" })
        end,
      })

      if vim.g.neovide then
        vim.o.guifont = "JetBrainsMono Nerd Font:h12"
        vim.g.neovide_opacity = 0.0
        vim.g.transparency = 0.8
        vim.g.neovide_cursor_vfx_mode = "pixiedust"
        vim.g.neovide_cursor_vfx_particle_lifetime = 0.9
        vim.g.neovide_cursor_vfx_particle_density = 0.9
      end
    '';
  };

  programs.alacritty = {
    enable = true;

    settings = {
      window = {
        opacity = 0.5;
        padding = {
          x = 15;
          y = 15;
        };
      };

      colors = {
        primary = {
          background = "0x0f111a";
          foreground = "0xD8DEE9";
        };
        cursor = {
          cursor = "0xD8DEE9";
        };
        normal = {
          black = "0x4C566A";
          red = "0xBF616A";
          green = "0xA3BE8C";
          yellow = "0xEBCB8B";
          blue = "0x81A1C1";
          magenta = "0xB48EAD";
          cyan = "0x88C0D0";
          white = "0xE5E9F0";
        };
      };

      font = {
        normal.family = "JetBrainsMono Nerd Font";
      };
    };
  };

}
