# Modern terminal TUI & workflow tools (yazi, lazygit, atuin, btop, fastfetch)
{ ... }:

{
  programs = {
    # Terminal file manager (`y` wrapper cds on exit)
    yazi = {
      enable = true;
      enableZshIntegration = true;
      shellWrapperName = "y";
    };

    # Git TUI (uses delta for syntax-highlighted diffs)
    lazygit = {
      enable = true;
      settings.git.pagers = [
        {
          colorArg = "always";
          pager = "delta --dark --paging=never";
        }
      ];
    };

    # SQLite shell history search on Ctrl+R (keeps Up arrow as normal Zsh history)
    atuin = {
      enable = true;
      enableZshIntegration = true;
      flags = [ "--disable-up-arrow" ];
      settings = {
        auto_sync = false;
        style = "compact";
        inline_height = 20;
      };
    };

    # System monitors, terminals & apps (managed via HM so Stylix themes them)
    btop.enable = true;
    fastfetch.enable = true;
    kitty.enable = true;
    wofi.enable = true;
    mangohud.enable = true;
    zellij.enable = true;
    zathura.enable = true;
    mpv = {
      enable = true;
      config.hwdec = "auto-safe";
    };
  };
}
