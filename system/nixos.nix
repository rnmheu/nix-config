{ config, pkgs, username, ... }:

{
  system.stateVersion = "23.11";
  nix = {
    settings = {
      experimental-features = ["nix-command" "flakes"];
      keep-outputs = true;
      keep-derivations = true;
    };
  };

  programs.zsh.enable = true;
  
  users.users.${username} = {
    isNormalUser = true;
    home = "/home/${username}";
    extraGroups = [ "networkmanager" "wheel" ];

    shell = pkgs.zsh;
  };

}

