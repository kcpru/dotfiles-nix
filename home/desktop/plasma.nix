# Declarative KDE Plasma 6 settings via plasma-manager
# overrideConfig = false preserves all your existing panels, widgets, and KWin tweaks;
# only options explicitly declared here are enforced on activation.
{ ... }:

{
  programs.plasma = {
    enable = true;
    overrideConfig = false;

    workspace.cursor = {
      theme = "ModernXP2";
      size = 32;
    };
  };
}

