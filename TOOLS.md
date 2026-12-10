# `framenix` Tools & Features Guide

A concise cheat sheet covering the tools and system features configured in this repo — what they do, how to use them, and where to edit them.

---

## 1. Terminal & Daily Workflow

### `yazi` — Terminal File Manager
- **Config:** `home/programs/terminal-tools.nix` (themed by Stylix)
- **Usage:**
  - Launch with `y` (instead of `yazi`) so your shell automatically `cd`s into the last visited directory when you quit (`q`).
  - Vim-style navigation: `h`/`j`/`k`/`l`, `Enter` to open, `Space` to select, `y`/`x`/`p` to copy/cut/paste, `d` to delete, `r` to rename, `/` to search, `z` to jump via `zoxide`, `Z` to jump via `fzf`.

### `lazygit` — Git TUI
- **Config:** `home/programs/terminal-tools.nix` (uses `delta` for syntax-highlighted diffs)
- **Usage:**
  - Run `lazygit` inside any Git repository.
  - Key shortcuts: `Space` (stage/unstage file), `Enter` (stage individual lines/hunks), `c` (commit), `P` (push), `p` (pull), `b` (branches), `?` (full keybind list).

### `atuin` — SQLite Shell History
- **Config:** `home/programs/terminal-tools.nix`
- **Usage:**
  - Press **`Ctrl+R`** in your terminal to open the interactive history search.
  - Press **`Ctrl+R`** again to cycle search scopes: current directory → current session → global history.
  - The Up arrow (`↑`) remains standard Zsh history navigation.
  - Useful commands: `atuin stats` (most-used command stats), `atuin search <query>`.

### `fzf` + `zoxide` — Fuzzy Search & Smart Directory Jumping
- **Config:** `home/programs/shell.nix`
- **Usage:**
  - **`Ctrl+T`** — fuzzy-find files and paste their path into the current command.
  - **`Alt+C`** — fuzzy-find subdirectories and immediately `cd` into them.
  - **`z <fragment>`** — jump to the most-visited directory matching the fragment (e.g. `z fram` → `~/framenix`).
  - **`zi`** — interactive directory picker backed by `fzf`.

### `comma` (`,`) + `nix-index-database` — Run Any Nixpkgs Binary Without Installing
- **Config:** `modules/core/nix.nix`
- **Usage:**
  - Prefix any uninstalled command with a comma:
    ```bash
    , jq --version
    , cowsay "hello nixos"
    , ncdu ~
    ```
  - Nix temporarily fetches and runs the package without adding it to your system config.
  - `nix-locate <filename>` — find which `nixpkgs` package provides a given binary or file.

### `direnv` + `nix-direnv` — Automatic Per-Project Dev Environments
- **Config:** `home/programs/shell.nix`
- **Usage:**
  - Create a `.envrc` file containing `use flake` (or `use nix`) inside a project directory and approve it once with `direnv allow`.
  - Entering the directory automatically loads its toolchain and environment variables (Node, Python, Rust, JDK, etc.); leaving unloads them cleanly.

### `git` + `delta` — Side-by-Side Diffs
- **Config:** `home/programs/shell.nix`
- **Usage:**
  - Standard `git diff`, `git show`, and `git log -p` automatically render side-by-side syntax-highlighted diffs; press `n` / `N` to jump between files.

### `nh` — Clean NixOS Rebuilds & Garbage Collection
- **Config:** `modules/core/nix.nix` + aliases in `home/programs/shell.nix`
- **Usage:**
  - `update` (`nh os switch`) — rebuilds with a `nom` progress bar and shows a clear package diff.
  - `preview` (`nh os test`) — tests changes without creating a bootloader entry.
  - `nh clean all` — manually prune old generations (runs automatically weekly with `--keep-since 14d --keep 5`).

### `btop`, `nvtop`, `fastfetch` — System & GPU Monitoring
- **Config:** `home/programs/terminal-tools.nix` & `home/packages.nix`
- **Usage:**
  - `btop` — CPU, RAM/zram, disk, and network monitor (themed by Stylix).
  - `nvtop` — live load, temperature, and VRAM monitor **separately for Radeon 760M (iGPU) and RX 6600 XT (eGPU)**.
  - `fastfetch` — fast hardware and OS summary.

### Additional CLI, Terminal & Media Utilities
- **Config:** `home/programs/terminal-tools.nix` (`zellij`, `zathura`, `mpv`) & `home/packages.nix`
- **Usage:**
  - `zellij` — terminal multiplexer with built-in bottom keybind bar (themed by Stylix).
  - `ripgrep` (`rg <pattern>`) — fast recursive code/text search respecting `.gitignore`.
  - `dust` — visual disk usage tree (`du` replacement).
  - `lazydocker` — TUI for Docker containers, logs, images, and volumes.
  - `gh` — GitHub CLI (`gh auth login`, `gh pr checkout`, `gh repo clone`).
  - `xh` — ergonomic HTTP/REST CLI client with colored JSON output.
  - `satty` — Wayland screenshot annotation editor (pipe from `grim -g "$(slurp)" -t ppm - | satty -f -`).
  - `mpv` / `imv` / `zathura` — lightweight keyboard-driven video, image, and PDF/EPUB viewers (with `mpv` VA-API hardware decoding and Stylix theming on `mpv` & `zathura`).
  - `kdenlive` — non-linear video editor.

---

## 2. Theming & Declarative Apps

### `stylix` — Unified Material Design 3 Theme (from Wallpaper)
- **Config:** `modules/desktop/stylix.nix` (`wallpaper` + `matugen` MD3 generator, fonts, terminal opacity) + `home/desktop/stylix.nix` (target overrides)
- **How to change colors:** update `wallpaper` (and optionally `matugenScheme`: `"scheme-tonal-spot"` or `"scheme-neutral"`) in `modules/desktop/stylix.nix` (remember `git add -N` for new files) and run `update`.
- **Themed automatically:** Spotify (`spicetify`), Antigravity IDE (`Stylix` color theme extension in `home/programs/antigravity.nix`), KDE Plasma 6 & Qt apps (`kde`), GTK apps, Alacritty & Kitty (colors, font, and `opacity = 0.5`), Chromium, Plymouth boot splash, GRUB (32px HiDPI), Hyprland borders & `hyprlock`, MangoHud, Wofi, `yazi`, `btop`, `bat`, `fzf`, `starship`, `lazygit`, `zellij`, `zathura`, `mpv`.
- **Excluded targets (managed separately without conflicts):**
  - `nvchad` — `kanagawa` theme in `home/programs/nvchad.nix`.

### Hyprland & Caelestia Shell Keybinds
- **Config:** `config/hypr/hyprland.lua` + `hypr-keybinds` helper in `home/desktop/hyprland.nix`
- **Interactive cheat sheet:** press **`SUPER + F1`** or **`SUPER + /`** anytime inside Hyprland to open a live, searchable `wofi` list of every active shortcut.
- **Caelestia panels:** `SUPER + D` (launcher), `SUPER + SHIFT + D` (dashboard), `SUPER + Escape` (session/power menu), `SUPER + N` (notifications sidebar), `SUPER + SHIFT + N` (Do Not Disturb), `SUPER + U` (utilities), `SUPER + G` (overview).
- **Capture & clipboard:** `Print` / `SUPER + SHIFT + P` (area → `satty`), `SHIFT + Print` / `SUPER + CTRL + P` (area → clipboard), `SUPER + SHIFT + V` (clipboard history via `cliphist`), `SUPER + ALT + L` (lock via `hyprlock`).

### Declarative Firefox
- **Config:** `modules/desktop/firefox.nix`
- **What it does:** disables telemetry, Pocket, and sponsored tiles, enables AMD VA-API hardware video decoding, and installs **uBlock Origin**, **Dark Reader**, and **SponsorBlock** (`normal_installed` — can be toggled or removed anytime).
- Uses NixOS Enterprise Policies so your existing Firefox profile (bookmarks, tabs, logins, Firefox Sync) stays completely untouched.

### `plasma-manager` — Declarative KDE Plasma 6 Settings
- **Config:** `home/desktop/plasma.nix`
- Configured with `overrideConfig = false`, so it **preserves** all existing panels, widgets, and KWin effects while enforcing only the options explicitly declared in `home/desktop/plasma.nix`.
- To inspect/export your current KDE configuration as Nix code:
  ```bash
  nix run github:nix-community/plasma-manager
  ```

### `spicetify` + Marketplace
- **Config:** `home/programs/spicetify.nix`
- Includes the **Marketplace** sidebar tab (`spicePkgs.apps.marketplace`) for browsing extensions, snippets, and themes inside Spotify.
- Because `spicetify-nix` builds Spotify into the read-only `/nix/store`, installing themes or custom apps directly from Marketplace does not persist; enable desired extensions/apps declaratively in `home/programs/spicetify.nix` (`enabledExtensions` / `enabledCustomApps`).

---

## 3. Sync, Sharing & Containers

### `tailscale` — Encrypted Mesh VPN (Remote Access from Phone / Outside LAN)
- **Config:** `modules/services/tailscale.nix` (`tailscale0` trusted in firewall, UDP `41641` open)
- **Usage:**
  1. Sign in on this laptop (enable `--ssh` to access a shell without exposing OpenSSH on LAN):
     ```bash
     sudo tailscale up --ssh
     ```
  2. Install the **Tailscale** app on your phone and sign in to the same account.
  3. Reach your laptop from anywhere via its MagicDNS hostname (`framenix`) or `100.x.y.z` Tailscale IP (e.g., SSH via Termius/Termux to `kcpru@framenix`, Syncthing, or local dev servers).

### `sunshine` + Moonlight — Low-Latency Desktop & Game Streaming (LAN + Tailscale)
- **Config:** `modules/services/sunshine.nix` (`capSysAdmin = true` for Wayland KMS capture, `autoStart = true`, works over LAN and `tailscale0`)
- **Setup & Usage:**
  1. Open **`https://localhost:47990`** on the laptop to create your Sunshine Web UI credentials.
  2. In **Moonlight** on your phone, tap **+** and enter the laptop's Tailscale IP (`tailscale ip -4`) or MagicDNS name (`framenix`) — on home Wi-Fi it also auto-discovers via Avahi.
  3. Tap the host in Moonlight to generate a 4-digit PIN, then enter it under **PIN** in the Sunshine Web UI (`https://localhost:47990`).
  4. Tip for AMD GPU: in Sunshine Web UI → Configuration → Audio/Video / AMD VA-API, keep hardware encoding (`vaapi`) enabled for low latency and low CPU usage.

### `syncthing` — Cloud-Free Folder Sync (e.g. Obsidian ↔ Phone)
- **Config:** `home/programs/syncthing.nix` + firewall ports in `modules/core/networking.nix` (`22000`, `21027`)
- **Usage:**
  1. Open **`http://127.0.0.1:8384`** in your browser.
  2. Install **Syncthing-Fork** (Android) or **Möbius Sync** (iOS) on your phone.
  3. Pair devices via QR code (Actions → Show ID) and share folders such as your Obsidian vault.

### `localsend` — Local Wi-Fi File Sharing (AirDrop Alternative)
- **Config:** `modules/core/networking.nix` (`programs.localsend`, port `53317`)
- **Usage:** open **LocalSend** on both devices on the same Wi-Fi network and send files directly with no cables or cloud accounts.

### `distrobox` — Full Distro Containers with `~/` & GPU Access
- **Config:** `home/packages.nix` (backed by your Docker setup)
- **Usage:**
  ```bash
  # Create a container (e.g. Ubuntu or Arch)
  distrobox create --name ubuntu --image ubuntu:24.04

  # Enter the container (shares your home directory and GPU)
  distrobox enter ubuntu

  # Export a GUI app from the container to your desktop launcher
  distrobox-export --app <app_name>
  ```

---

## 4. Framework 13 & eGPU Utilities

- **Fingerprint Reader (`modules/hardware/fingerprint.nix`):**
  - `sudo fprint-reset` — wipes stale onboard flash templates on the Goodix MOC sensor (`27c6:609c`).
  - `fprintd-enroll` — enroll a new fingerprint.
- **Framework EC & Battery (`nixos-hardware` + `modules/hardware/power.nix`):**
  - Battery charge limit defaults to **80%** on boot.
  - Temporarily raise to 100% before traveling: `sudo framework-tool --charge-limit 100` (or via KDE Power Management).
  - Firmware / BIOS updates: `fwupdmgr refresh && fwupdmgr get-updates`.
- **RX 6600 XT eGPU (`modules/hardware/egpu.nix`):**
  - Plug in the eGPU **before** logging in at `ly`, and **log out** to `ly` before unplugging it.
  - Verify active GPU priority: `ls -l /dev/dri/egpu /dev/dri/igpu && echo "$KWIN_DRM_DEVICES"`.
  - Recommended Steam launch options for a 4K 144 Hz monitor (render at 1440p → FSR upscale to 4K):
    ```bash
    gamemoderun gamescope -w 2560 -h 1440 -W 3840 -H 2160 -r 144 -F fsr -f -- %command%
    ```
  - **ProtonUp-Qt (`protonup-qt`):** GUI manager for installing and updating Proton-GE builds for Steam and Lutris.
