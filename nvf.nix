{  config, pkgs, lib, ... }:
{
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        viAlias = true;
        vimAlias = true;

        theme = {
          enable = true;
          default = "catppuccin";
          themes.catppuccin.enable = true;
        };

        statusline.lualine.enable = true;
        telescope.enable = true;
        autocomplete.nvim-cmp.enable = true;
        treesitter.enable = true;

        options = {
          tabstop = 2;
          shiftwidth = 2;
          expandtab = true;
          number = true;
          relativenumber = true;
        };

        lsp = {
          enable = true;
          formatOnSave = true;
          lightbulb.enable = true;
        };

        languages = {
          markdown.enable = true;
          tsx.enable = true;
          rust.enable = true;
          python.enable = true;
          lua.enable = true;
          nix = {
            enable = true;
            lsp.enable = false;
            format.enable = false;
          };
        };
      };
    };
  };
}
