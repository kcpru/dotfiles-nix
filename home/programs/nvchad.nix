# Neovim (NvChad via nix4nvchad) with LSP servers and Neovide GUI settings
{ pkgs, ... }:

{
  programs.nvchad = {
    enable = true;
    hm-activation = true;
    backup = false;

    extraPackages = with pkgs; [
      # Search & Treesitter
      ripgrep
      fd
      tree-sitter

      # LSP servers & formatters
      typescript-language-server
      vscode-langservers-extracted
      nil
      nixpkgs-fmt
      lua-language-server
      stylua
    ];

    chadrcConfig = ''
      local M = {}

      M.base46 = {
        theme = "kanagawa",
        transparency = true,
      }

      return M
    '';

    extraConfig = ''
      vim.o.relativenumber = true

      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          local hl = vim.api.nvim_set_hl
          hl(0, "Normal",     { bg = "none" })
          hl(0, "NormalNC",   { bg = "none" })
          hl(0, "SignColumn", { bg = "none" })
          hl(0, "LineNr",     { bg = "none" })
          hl(0, "FoldColumn", { bg = "none" })
        end,
      })

      if vim.g.neovide then
        vim.o.guifont = "JetBrainsMono Nerd Font:h12"
        vim.g.neovide_opacity = 0.0
        vim.g.transparency = 0.8
        vim.g.neovide_cursor_vfx_mode = "pixiedust"
        vim.g.neovide_cursor_vfx_particle_lifetime = 0.9
        vim.g.neovide_cursor_vfx_particle_density = 0.9
      end
    '';
  };
}
