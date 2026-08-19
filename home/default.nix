{ useDM ? true, isWSL ? false, inputs, username }:

{ config, lib, pkgs, ... } : {
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./alacritty.nix
    ./zellij.nix
    ./zsh.nix
    ./nvim
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "23.11";

    packages = with pkgs; [
      git
      gitui
      zellij
      bat
#      ripgrep
      skim
      eza
      curl
      xclip
      direnv
      claude-code
      go-task
#      skk-dicts # for skkeleton
      deno # for denops.vim
#      nodejs-slim_20 # for gh copilot
    ] ++ (lib.optionals (useDM) [
      firefox
      thunderbird
      chromium
      alacritty
      alacritty-theme
      papirus-icon-theme
    ]) ++ (lib.optionals (isWSL) [
      wl-clipboard
    ]);

    sessionVariables = {
      EDITOR = "nvim";
    };
    
    file = (if (useDM) then {
      "wallpaper.png" = {
        target = "/Wallpaper/wallpaper.png";
	      source = ./wallpaper/nix-wallpaper-nineish-solarized-light.png;
       };
      } else {});
  };
  
 # themes
  catppuccin.autoEnable = true;
  catppuccin.flavor = "latte";
  gtk = (if (!isWSL) then {
    enable = true;
    gtk4 = {
      theme = {
        name = "Adwaita";
      };
      iconTheme = {
        name = "Papirus";
	package = pkgs.papirus-icon-theme;
      };
     };
  } else {});

#  xdg.configFile = (if (!isWSL) then {
#    "gtk-4.0/assets".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/assets";
#    "gtk-4.0/gtk.css".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/gtk.css";
#    "gtk-4.0/gtk-dark.css".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/gtk-dark.css"; 
#  } else {});

  programs.git = {
    enable = true;
    settings = {
      user = {
        email = "rnm@nekraph.com";
        name = "rn matsumoto";
      };
      init.defaultBranch = "main";
    };
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.bat = {
    enable = true;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
  };

  programs.firefox = {
    enable = useDM;
  };
  programs.thunderbird = {
    enable = useDM;
  };

  programs.obsidian = {
    enable = useDM;
  };
  programs = {
    nixvim.enable = true;
#    ripgrep.enable = true;
    skim.enable = true;
    home-manager.enable = true;
  };

}
