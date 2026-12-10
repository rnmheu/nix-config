{ ... }:
{
  xdg.configFile = {
    "emacs/init.el".source = ./init.el;
    "emacs/early-init.el".source = ./early-init.el;
    "emacs/custom.el".source = ./custom.el;
    "emacs/user-lisp/config.org".source = ./user-lisp/config.org;
    "emacs/user-lisp/config.el".source = ./user-lisp/config.el;
  };
}
