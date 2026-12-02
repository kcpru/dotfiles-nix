# hosts/

Per-machine NixOS entry points.

## What goes here
- One subdirectory per host (e.g. `hosts/framenix/`).
- `configuration.nix`: host-specific settings (`networking.hostName`, `system.stateVersion`) and the list of `modules/` enabled on this machine.
- `hardware-configuration.nix`: auto-generated disk mounts, kernel modules, and hardware UUIDs for that specific machine.

## What does NOT go here
- Reusable system configuration (put in `modules/`).
- User dotfiles or personal apps (put in `home/`).

