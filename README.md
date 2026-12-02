# framenix

Declarative **NixOS (unstable) + Home Manager** configuration for host `framenix` (Framework Laptop 13 AMD Ryzen 7040 + RX 6600 XT eGPU).

For a complete usage cheat sheet covering installed tools (`yazi`, `lazygit`, `atuin`, `comma`, `direnv`, `stylix`, `syncthing`, `localsend`, `distrobox`, `plasma-manager`, `spicetify`, eGPU, `fprint-reset`), see **[TOOLS.md](./TOOLS.md)**.

## Repository Structure

```text
framenix/
├── flake.nix                         # Flake entry point (inputs, nixosConfigurations, formatter)
├── hosts/framenix/
│   ├── configuration.nix             # Composes system modules for this host
│   └── hardware-configuration.nix    # Auto-generated NixOS hardware configuration
├── modules/                          # System-level NixOS modules
│   ├── core/                         # boot, locale, nix, networking, performance, security, users
│   ├── desktop/                      # ly, Hyprland (UWSM), Plasma 6, Stylix, Firefox, XDG portals, fonts
│   ├── hardware/                     # audio (PipeWire + DSP), bluetooth, eGPU, fingerprint, GPU, power, printing, bolt
│   ├── services/                     # Docker (rootless), OpenSSH, VirtualBox
│   ├── gaming.nix                    # Steam, Gamescope, Gamemode, Lutris, Wine/DXVK/VKD3D, MangoHud, ProtonUp-Qt
│   └── packages.nix                  # Minimal core system utilities
├── home/                             # Home Manager modules (user kcpru)
│   ├── kcpru.nix                     # User entry point
│   ├── desktop/                      # cursor (ModernXP2), Hyprland/Tofi configs, Caelestia, plasma-manager, Stylix
│   ├── programs/                     # Alacritty, NvChad, Zsh+Starship+Git/Delta, TUI tools, Syncthing, Spicetify
│   └── packages.nix                  # Categorized user applications
└── config/                           # Raw config files symlinked to ~/.config
    ├── hypr/                         # Hyprland + Hyprpaper
    └── tofi/                         # Tofi launcher themes
```

## Useful Commands (Zsh Aliases)

| Alias | Command | Description |
| :--- | :--- | :--- |
| `update` | `nh os switch` | Build and activate the new configuration (with package diff) |
| `preview` | `nh os test` | Test the configuration without adding a bootloader entry |
| `check` | `nix flake check ~/framenix` | Validate the flake |
| `fmt` | `nix fmt ~/framenix` | Format all `.nix` files (`nixfmt-tree`) |

> [!NOTE]
> Because this repository uses Nix flakes, every newly created file must be tracked by Git (`git add` or `git add -N`) before Nix will include it in builds.
