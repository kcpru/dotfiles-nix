# modules/

System-level NixOS modules (require root, apply machine-wide).

## Structure & what goes here
- `core/` — foundational system setup: bootloader, timezone/keyboard layout, Nix & nixpkgs settings, NetworkManager & firewall, memory/CPU responsiveness (`zramSwap`, `earlyoom`, `ananicy`), PAM/security, and user accounts.
- `desktop/` — system-wide graphical stack: display manager (`ly`), session registration (Hyprland + UWSM, Plasma 6), Stylix (`#0f111a` Deep Ocean theme), declarative Firefox policies/extensions, XDG portals, system fonts, and global Wayland variables.
- `hardware/` — device support and drivers: GPU (`hardware.graphics` + ROCm OpenCL), eGPU KWin priority (`egpu.nix`), audio (PipeWire + Framework 13 speaker DSP), Bluetooth, fingerprint reader, power management (80% charge limit), printing (CUPS), and USB4/Thunderbolt (`bolt`).
- `services/` — system daemons and virtualization: Docker, OpenSSH, VirtualBox.
- `gaming.nix` — Steam, Gamescope, Wine/DXVK/VKD3D, Lutris, Gamemode, MangoHud.
- `packages.nix` — minimal system-wide CLI tools (available even to root/recovery) and Firefox.

## What does NOT go here
- Personal desktop apps, editor configs, shell aliases, or dotfiles in `~/.config` (put in `home/`).

