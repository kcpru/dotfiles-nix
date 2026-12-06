# Docker daemon with rootless mode and weekly automatic pruning
{ ... }:

{
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      dates = "weekly";
      flags = [
        "--all"
        "--filter=until=168h"
      ];
    };
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };
}
