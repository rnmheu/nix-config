{ ... }:
{
  xdg.configFile = {
    "emacs/init.el".source = ./init.el;
    "emacs/early-init.el".source = ./early-init.el;
    "emacs/lisp/config.org".source = ./lisp/config.org;
    "emacs/lisp/config.el".source = ./lisp/config.el;
    "emacs/lisp/config.elc".source = ./lisp/config.elc;
    "emacs/custom.el".source = ./custom.el;
  };
}
