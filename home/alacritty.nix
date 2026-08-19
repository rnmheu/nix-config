{ config, pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        padding.x = 10;
        padding.y = 10;
      };
      font.size = 10;
      font.offset.y = 5;
      general.import = [ "${pkgs.alacritty-theme}/share/alacritty-theme/catppuccin_latte.toml" ];
    };
  };
}
