# Declarative Firefox policies, VA-API hardware decoding, and default extensions
# Uses NixOS Enterprise Policies so your existing profile (bookmarks, tabs, Sync) stays intact.
{ ... }:

let
  mkExtension = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "normal_installed";
  };
in
{
  programs.firefox = {
    enable = true;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false; # Keep Firefox Sync available
      DontCheckDefaultBrowser = true;
      OfferToSaveLogins = false;

      EnableTrackingProtection = {
        Value = true;
        Locked = false;
        Cryptomining = true;
        Fingerprinting = true;
      };

      FirefoxHome = {
        Search = true;
        TopSites = true;
        SponsoredTopSites = false;
        Highlights = false;
        Pocket = false;
        SponsoredPocket = false;
        Snippets = false;
      };

      ExtensionSettings = {
        "uBlock0@raymondhill.net" = mkExtension "ublock-origin";
        "addon@darkreader.org" = mkExtension "darkreader";
        "sponsorBlocker@ajay.app" = mkExtension "sponsorblock";
      };
    };

    preferences = {
      # Hardware video decoding (VA-API / WebRender on AMD Radeon 760M & RX 6600 XT)
      "gfx.webrender.all" = true;
      "media.ffmpeg.vaapi.enabled" = true;
      "widget.dmabuf.force-enabled" = true;

      # Smooth scrolling & less UI noise
      "browser.aboutConfig.showWarning" = false;
      "browser.newtabpage.activity-stream.showSponsored" = false;
      "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
    };
  };
}

