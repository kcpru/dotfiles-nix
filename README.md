# framenix

Deklaratywna konfiguracja **NixOS (unstable) + Home Manager** dla hosta `framenix`.

## Struktura repozytorium

```text
framenix/
├── flake.nix                         # Wejście flake'a (inputs, nixosConfigurations, formatter)
├── hosts/framenix/
│   ├── configuration.nix             # Składa moduły systemowe dla hosta
│   └── hardware-configuration.nix    # Konfiguracja sprzętowa wygenerowana przez NixOS
├── modules/                          # Moduły systemowe NixOS
│   ├── core/                         # boot, locale, nix, networking, security, users
│   ├── desktop/                      # ly, Hyprland (UWSM), Plasma 6, portale XDG, fonty
│   ├── hardware/                     # audio (PipeWire), bluetooth, fingerprint, GPU, power, printing
│   ├── services/                     # Docker (rootless), OpenSSH, VirtualBox
│   ├── gaming.nix                    # Steam, Gamescope, Lutris, Wine/DXVK/VKD3D, MangoHud
│   └── packages.nix                  # Podstawowe narzędzia systemowe i Firefox
├── home/                             # Moduły Home Manager (użytkownik kcpru)
│   ├── kcpru.nix                     # Punkt wejścia użytkownika
│   ├── desktop/                      # kursor (ModernXP2), pliki Hyprland/Tofi, Caelestia shell
│   ├── programs/                     # Alacritty, NvChad, Zsh+Starship, Spicetify
│   └── packages.nix                  # Aplikacje użytkownika pogrupowane tematycznie
└── config/                           # Surowe pliki konfiguracyjne linkowane do ~/.config
    ├── hypr/                         # Hyprland + Hyprpaper
    └── tofi/                         # Konfiguracja launchera Tofi
```

## Przydatne polecenia (aliasy Zsh)

| Alias | Polecenie | Opis |
| :--- | :--- | :--- |
| `update` | `sudo nixos-rebuild switch --flake ~/framenix#framenix` | Zbuduj i aktywuj nową konfigurację |
| `preview` | `sudo nixos-rebuild test --flake ~/framenix#framenix` | Przetestuj bez zapisu do bootloadera |
| `check` | `nix flake check ~/framenix` | Sprawdź poprawność flake'a |
| `fmt` | `nix fmt ~/framenix` | Sformatuj wszystkie pliki `.nix` (`nixfmt`) |

> [!NOTE]
> Ponieważ repozytorium korzysta z Nix flakes, każdy nowo utworzony plik musi być dodany do gita (`git add` lub `git add -N`), aby Nix go uwzględnił podczas budowania.

