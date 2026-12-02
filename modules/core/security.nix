# Real-time scheduling and PAM authentication rules
{ ... }:

{
  security.rtkit.enable = true;

  # Allow fingerprint for sudo, keep TTY login password-only
  security.pam.services = {
    login.fprintAuth = false;
    sudo.fprintAuth = true;
  };
}
