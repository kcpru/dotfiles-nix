# home/

User-level Home Manager configuration (applies only to user `kcpru`, lives under `~/`).

## Structure & what goes here
- `kcpru.nix` — main entry point for the user (`home.username`, `home.stateVersion`, and imports).
- `desktop/` — per-user desktop customization: cursor theme (`ModernXP2`), symlinks to `~/.config/hypr`, Caelestia Hyprland shell, MIME defaults, `plasma-manager`, and Stylix target overrides.
- `programs/` — declaratively configured user tools: Alacritty (themed by Stylix), NvChad/Neovim, Zsh + Starship + Git/Delta + direnv/fzf/zoxide, TUI tools (`yazi`, `lazygit`, `atuin`, `btop`, `fastfetch`), Syncthing, and Spicetify.
- `packages.nix` — all user-facing GUI applications and CLI utilities, grouped by category.

## What does NOT go here
- System services, drivers, display managers, firewall rules, or anything requiring root (put in `modules/`).

