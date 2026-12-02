# Timezone, TTY console keymap, and X11/Wayland keyboard layout
{ ... }:

{
  time.timeZone = "Europe/Warsaw";

  console.keyMap = "pl2";

  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  environment.sessionVariables = {
    XKB_DEFAULT_LAYOUT = "pl";
    XKB_DEFAULT_VARIANT = "";
  };
}
