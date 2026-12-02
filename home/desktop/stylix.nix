# Home Manager Stylix target overrides (keep custom configs conflict-free)
{ ... }:

{
  stylix.targets = {
    # Managed directly with exact 16-color palette in home/programs/alacritty.nix
    alacritty.enable = false;
    # Managed by nix4nvchad (home/programs/nvchad.nix)
    neovim.enable = false;
    # Managed by spicetify-nix (home/programs/spicetify.nix)
    spicetify.enable = false;
    # Keep KDE Plasma theme/colors flexible alongside plasma-manager
    kde.enable = false;
  };
}

