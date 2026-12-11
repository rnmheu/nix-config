{ hasGUI ? true, isWSL ? false, standalone ? false, inputs, username }:

{ config, lib, pkgs, ... } : {
  imports = [
    ./zellij.nix
    ./zsh.nix
    ./nvim
    ./git
  ] ++ (lib.optionals (hasGUI) [
    ./emacs
    ./alacritty
  ]);

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "23.11";

    packages = with pkgs; [
      git
      gitui
      zellij
      bat
      ripgrep
      eza
      curl
      xclip
      direnv
      go-task
      nil
      go
      gopls
    ] ++ (lib.optionals (hasGUI) [
      firefox
      thunderbird
      chromium
      alacritty
      emacs31
      obsidian
      papirus-icon-theme
      openscad-unstable
      orca-slicer
    ]);

    sessionVariables = {
      EDITOR = "nvim";
    };
    
    file = (if (hasGUI) then {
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

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
  };

 programs.home-manager.enable = true;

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
