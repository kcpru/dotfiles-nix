{ lib, ... }:

{
  security.rtkit.enable = true;

  security.pam.services.gdm.fprintAuth = true;
  security.pam.services.gdm-password.fprintAuth = true;
  security.pam.services.login.fprintAuth = lib.mkForce true;
  security.pam.services.sudo.fprintAuth = true;
}
