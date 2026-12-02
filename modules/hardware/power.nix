# Power management (power profiles, battery monitoring, and 80% charge limit)
{ ... }:

{
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Cap battery charge at 80% on boot via Framework EC (override anytime with
  # `sudo framework-tool --charge-limit 100` or KDE Power Management)
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="power_supply", KERNEL=="BAT1", ATTR{charge_control_end_threshold}="80"
  '';
}
