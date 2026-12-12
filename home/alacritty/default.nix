{ config, ... }:
{
  xdg.configFile = {
    "alacritty/alacritty.toml".source = ./alacritty.toml;
    "alacritty/modus-operandi-deuteranopia.toml".source = ./modus-operandi-deuteranopia.toml;
  };
}
