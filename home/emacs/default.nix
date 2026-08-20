{ ... }:
{
  xdg.configFile = {
    "emacs/init.el".source = ./init.el;
    "emacs/early-init.el".source = ./early-init.el;
    "emacs/config.org".source = ./config.org;
    "emacs/custom.el".source = ./custom.el;
  };
}
