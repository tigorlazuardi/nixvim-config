# Default colorscheme. tokyonight + catppuccin stay lazy (`:colorscheme <name>`).
{ lib, mkPlugin, ... }:
{
  programs.nixvim = {
    # mkForce: several colorscheme modules are enabled, so plain priorities collide.
    colorscheme = lib.mkForce "rose-pine";
    colorschemes.rose-pine = {
      enable = lib.mkDefault true;
      package = mkPlugin "rose-pine" { };
      lazyLoad.enable = lib.mkDefault true;
      settings = lib.mkDefault {
        variant = "main";
        styles.transparency = true;
        # Subtle inlay hints: no bg block, dim fg, italic.
        highlight_groups.LspInlayHint = {
          fg = "muted";
          bg = "NONE";
          italic = true;
        };
      };
    };
  };
}
