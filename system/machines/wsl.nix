{ pkgs, ... }: {
  imports = [];

  wsl = {
    enable = true;
    wslConf.automount.root = "/mnt";
    defaultUser = "rnmheu";
    wslConf.user.default = "rnmheu";
    startMenuLaunchers = true;
  };
}
