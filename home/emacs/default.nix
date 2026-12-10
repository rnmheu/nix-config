{ ... }:
{
  xdg.configFile = {
    "emacs/init.el".source = ./init.el;
    "emacs/early-init.el".source = ./early-init.el;
    "emacs/custom.el".source = ./custom.el;
  };
}
