# Power management (power profiles and battery monitoring)
{ ... }:

{
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
}
