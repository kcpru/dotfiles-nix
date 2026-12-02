{ ... }:

{
  security.rtkit.enable = true;

  security.pam.services.login.fprintAuth = false;
  security.pam.services.sudo.fprintAuth = true;
}
