{ config, ... }: {
  xdg.configFile = {
    "git/config".source = ./config;
  };
}