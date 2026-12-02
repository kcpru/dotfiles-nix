# OpenSSH server (disabled by default; no remote login needed on this laptop)
{ ... }:

{
  services.openssh = {
    enable = false;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
    };
  };
}
