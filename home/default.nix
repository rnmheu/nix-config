{ useDM ? true, isWSL ? false, inputs, username }:

{ config, lib, pkgs, ... } : {
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./alacritty.nix
    ./starship.nix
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
      starship
      bat
#      ripgrep
      skim
      eza
      curl
      xclip
      direnv
      go-task
#      skk-dicts # for skkeleton
      deno # for denops.vim
#      nodejs-slim_20 # for gh copilot
    ] ++ (lib.optionals (useDM) [
      firefox
      chromium
      alacritty
      alacritty-theme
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
    gtk4.theme = {
      name = "Catppuccin-Latte";
      package = pkgs.catppuccin-gtk.override {
        accents = ["blue"];
	size = "compact";
	tweaks = [ "rimless" "black" ];
	variant = "latte";
      };
    };
  } else {});

  xdg.configFile = (if (!isWSL) then {
    "gtk-4.0/assets".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/assets";
    "gtk-4.0/gtk.css".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/gtk.css";
    "gtk-4.0/gtk-dark.css".source = "${config.gtk.gtk4.theme.package}/share/themes/${config.gtk.gtk4.theme.name}/gtk-4.0/gtk-dark.css"; 
  } else {});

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

  programs.zsh = {
    oh-my-zsh = {
      enable = true;
      theme = "minimal";
      plugins = [ "git" "eza" ];
    };
  };
  programs = {
    nixvim.enable = true;
#    ripgrep.enable = true;
    skim.enable = true;
    home-manager.enable = true;
  };

}
