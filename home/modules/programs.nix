{
  pkgs,
  spicetify-nix,
  ...
}:

let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.system};

in
{
  programs = {
    git.enable = true;
    eza.enable = true;
    bat.enable = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.spicetify = {
    enable = true;

    #  enabledExtensions = with spicePkgs.extensions; [
    #    #adblockify
    #    #hidePodcasts
    #    #shuffle
    #  ];
    theme = spicePkgs.themes.catppuccin;
    colorScheme = "mocha";
  };
}
