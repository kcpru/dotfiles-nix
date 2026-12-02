# Spotify client themed with Spicetify (Catppuccin Mocha) + Spicetify Marketplace
# Note: in spicetify-nix, Spotify lives in the read-only /nix/store, so Marketplace
# is best for browsing (JS extensions/CSS snippets stored in localStorage may work,
# while themes & custom apps should be enabled declaratively below).
{ pkgs, spicetify-nix, ... }:

let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.spicetify = {
    enable = true;
    theme = spicePkgs.themes.catppuccin;
    colorScheme = "mocha";

    # Internal Spicetify Marketplace store tab
    enabledCustomApps = with spicePkgs.apps; [
      marketplace
      lyricsPlus
      # newReleases
      betterLibrary
    ];

    # Declarative extensions (uncomment or add names found in Marketplace)
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      # hidePodcasts
      shuffle
      beautiful-lyrics
    ];
  };
}
