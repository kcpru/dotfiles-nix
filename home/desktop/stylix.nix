# Home Manager Stylix target overrides (keep custom configs conflict-free)
{ ... }:

{
  stylix.targets = {
    # Managed by nix4nvchad (home/programs/nvchad.nix)
    neovim.enable = false;
    # Managed by spicetify-nix (home/programs/spicetify.nix)
    spicetify.enable = false;
    # KDE Plasma 6 manages its own Qt platform theme
    kde.enable = false;
    qt.enable = false;
    # Avoid unnecessary GNOME shell theme build
    gnome.enable = false;
  };
}
