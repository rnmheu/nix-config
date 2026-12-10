{ useDM ? true, isWSL ? false, standalone ? false, inputs, username }:

{ config, lib, pkgs, ... } : {
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./alacritty.nix
    ./zellij.nix
    ./zsh.nix
    ./nvim
    ./emacs
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "23.11";

    packages = with pkgs; [
      git
      gitui
      emacs31
      zellij
      bat
      ripgrep
      skim
      eza
      curl
      xclip
      direnv
      claude-code
      go-task
      skkDictionaries.l # for skkeleton
      deno # for denops.vim
    ] ++ (lib.optionals (useDM) [
      firefox
      thunderbird
      chromium
      alacritty
      alacritty-theme
      papirus-icon-theme
      openscad-unstable
      orca-slicer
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
        name = "Rina SAGAWA";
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
    ripgrep.enable = true;
    skim = {
      enable = true;
      enableZshIntegration = true;
      defaultCommand = "rg --files --hidden --follow --glob '!.git/*'";
      fileWidgetCommand = "rg --files --hidden --follow --glob '!.git/*'";
    };
    home-manager.enable = true;
  };

  # 非NixOS環境ではnix.gcが使えないため、systemdユーザータイマーで代替する
  systemd.user.services = lib.optionalAttrs standalone {
    nix-gc = {
      Unit.Description = "Nix store garbage collection";
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.writeShellScript "nix-gc" ''
          ${pkgs.nix}/bin/nix-collect-garbage --delete-older-than 30d
          ${pkgs.nix}/bin/nix-store --optimise
        ''}";
      };
    };
  };

  systemd.user.timers = lib.optionalAttrs standalone {
    nix-gc = {
      Unit.Description = "Weekly Nix store garbage collection";
      Timer = {
        OnCalendar = "weekly";
        Persistent = true;
      };
      Install.WantedBy = [ "timers.target" ];
    };
  };

}
