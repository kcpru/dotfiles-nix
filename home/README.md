# home/

User-level Home Manager configuration (applies only to user `kcpru`, lives under `~/`).

## Structure & what goes here
- `kcpru.nix` — main entry point for the user (`home.username`, `home.stateVersion`, and imports).
- `desktop/` — per-user desktop customization: cursor theme (`ModernXP2`), symlinks to `~/.config/{hypr,tofi}`, and user-level Hyprland shell (`caelestia`).
- `programs/` — declaratively configured user tools: Alacritty, NvChad/Neovim, Zsh + Starship + Git/eza/bat, and Spicetify.
- `packages.nix` — all user-facing GUI applications and CLI utilities, grouped by category.

## What does NOT go here
- System services, drivers, display managers, firewall rules, or anything requiring root (put in `modules/`).

