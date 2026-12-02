# CUPS printing service and Samsung printer driver
{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [ pkgs.samsung-unified-linux-driver ];
  };
}
