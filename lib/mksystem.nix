{ nixpkgs, inputs, username, catppuccin }:

name:
{ system, isWSL ? false, hasGUI ? true}:

let
  machineConfig = ../system/machines/${name}.nix;
  osConfig = ../system/nixos.nix;

in nixpkgs.lib.nixosSystem rec {

  inherit system;

  modules = [
    ( if isWSL then {
      imports = [
        inputs.nixos-wsl.nixosModules.wsl
        inputs.vscode-server.nixosModules.default
      ];
      services.vscode-server.enable = true;
    } else {} )
    
    machineConfig
    osConfig

    { nixpkgs.config.allowUnfree = true; }
    
    inputs.home-manager.nixosModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = {
        imports = [
	  (import ../home/default.nix {
	    inherit inputs username hasGUI isWSL;
          })
	  catppuccin.homeModules.catppuccin
	];
      }; 
    }

    {
      config._module.args = {
        inherit isWSL hasGUI inputs username;
	currentSystem = system;
      };
    }
  ];
}
