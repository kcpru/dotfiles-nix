# Display manager (ly TUI greeter)
{ ... }:

{
  services.displayManager.ly = {
    enable = true;
    settings = {
      box_title = "framenix";
      initial_info_text = "eGPU: plug before login, logout to unplug";
      battery_id = "BAT1";
      input_len = 42;

      clear_password = true;
      vi_mode = true;
      bigclock = "en";

      full_color = true;
      fg = "0x00D8DEE9";
      bg = "0x000F111A";

      animation = "matrix";
    };
  };

  services.displayManager.sddm.enable = false;
}
