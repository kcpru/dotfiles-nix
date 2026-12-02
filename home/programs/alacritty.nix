# Alacritty terminal emulator (exact 16-color Material Deep Ocean #0f111a palette)
{ ... }:

{
  programs.alacritty = {
    enable = true;

    settings = {
      window = {
        opacity = 0.5;
        padding = {
          x = 15;
          y = 15;
        };
      };

      colors = {
        primary = {
          background = "#0f111a";
          foreground = "#a6accd";
        };
        cursor = {
          text = "CellBackground";
          cursor = "#a6accd";
        };
        selection = {
          text = "#0f111a";
          background = "#a6accd";
        };
        normal = {
          black = "#1a1c25";
          red = "#f07178";
          green = "#c3e88d";
          yellow = "#ffcb6b";
          blue = "#82aaff";
          magenta = "#c792ea";
          cyan = "#89ddff";
          white = "#a6accd";
        };
        bright = {
          black = "#3b3e4c";
          red = "#ff8b92";
          green = "#ddffa7";
          yellow = "#ffe585";
          blue = "#9cc4ff";
          magenta = "#e1acff";
          cyan = "#a3f7ff";
          white = "#ffffff";
        };
      };

      font.normal.family = "JetBrainsMono Nerd Font";
    };
  };
}
