# config/

Raw, non-Nix configuration files symlinked directly into `~/.config/` by Home Manager (`home/desktop/hyprland.nix`).

## What goes here
- `hypr/` — Hyprland (`hyprland.conf`), Hyprpaper (`hyprpaper.conf`), and wallpaper assets (`wp.jpg`).
- `tofi/` — Tofi launcher themes/configs (`configA`, `configV`).

## What does NOT go here
- Nix modules (`.nix` files belong in `modules/` or `home/`).
- Programs already managed declaratively via Home Manager options (e.g. Alacritty, Zsh, NvChad).

