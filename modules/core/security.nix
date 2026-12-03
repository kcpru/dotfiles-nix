# Real-time scheduling and PAM authentication rules
{
  config,
  lib,
  pkgs,
  ...
}:

{
  security.rtkit.enable = true;

  # Allow fingerprint for sudo, keep raw TTY login password-only
  security.pam.services = {
    login.fprintAuth = false;
    sudo.fprintAuth = true;

    # Custom ly auth stack:
    # - Type password + Enter -> immediate password login (+ KWallet unlock)
    # - Leave password empty + Enter -> falls through immediately to fingerprint
    ly.rules.auth = lib.mkForce {
      unix-early = {
        order = 10100;
        control = "optional";
        modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
        args = [
          "likeauth"
          "nodelay"
        ];
      };
      kwallet = {
        order = 10200;
        control = "optional";
        modulePath = "${pkgs.kdePackages.kwallet-pam}/lib/security/pam_kwallet5.so";
      };
      unix = {
        order = 10300;
        control = "sufficient";
        modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
        args = [
          "likeauth"
          "use_first_pass"
          "nodelay"
        ];
      };
      fprintd = {
        order = 10400;
        control = "sufficient";
        modulePath = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
      };
      deny = {
        order = 10500;
        control = "required";
        modulePath = "${config.security.pam.package}/lib/security/pam_deny.so";
      };
    };
  };
}
