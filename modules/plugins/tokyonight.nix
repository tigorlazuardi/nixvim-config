# Pilot plugin: proves pin-per-plugin + lz.n colorscheme trigger.
{ lib, mkPlugin, ... }:
{
  programs.nixvim = {
    # Lazy alternative; default colorscheme is set in rose-pine.nix.
    colorschemes.tokyonight = {
      enable = lib.mkDefault true;
      package = mkPlugin "tokyonight.nvim" {
        nvimSkipModules = [ "tokyonight.docs" ];
      };
      # Trigger on startup via colorscheme; nixvim will emit the colorscheme name
      lazyLoad.enable = lib.mkDefault true;
      settings = lib.mkDefault {
        transparent = true;
        styles = {
          sidebars = "transparent";
          floats = "transparent";
        };
        # Subtle inlay hints: no bg block, dim fg, italic.
        on_highlights.__raw = ''
          function(hl, c)
            hl.LspInlayHint = { bg = "NONE", fg = c.dark3, italic = true }
          end
        '';
      };
    };
  };
}
