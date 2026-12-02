# VirtualBox hypervisor host with Extension Pack
{ ... }:

{
  virtualisation.virtualbox.host = {
    enable = true;
    enableExtensionPack = true;
  };
}
