{ config, ... }:
{
  xdg.configFile = {
    "emacs/init.el".source = ./init.el;
    "emacs/early-init.el".source = ./early-init.el;
    "emacs/custom.el".source = ./custom.el;
    "emacs/user-lisp".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/emacs/user-lisp";
  };
}
