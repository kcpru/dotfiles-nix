# Goodix fingerprint reader (fprintd + libfprint TOD driver)
{ pkgs, ... }:

{
  # TODO: If enroll fails, the reader may still hold old templates (e.g., Windows Hello).
  # Clear the device first before enrolling.
  services.fprintd = {
    enable = true;
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix;
    };
  };
}
