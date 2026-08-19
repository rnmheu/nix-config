{ pkgs, ... }:

let
  buildVimPlugin = { name, owner, rev, sha256 }: pkgs.vimUtils.buildVimPlugin rec {
    inherit name;
    src = pkgs.fetchFromGitHub {
      inherit owner rev sha256;
      repo = name;
    };
  };
in
{
    programs.nixvim = {
        extraPlugins = [
            (buildVimPlugin {
                name = "skkeleton";
                owner = "vim-skk";
                rev = "cb6e529dada798929deefd879e32e418dab1c6ac";
                sha256 = "10xz2wfblm9daqcrvyvp6szixbnvv0qi8ygn53dddkyd9775vmn9";
             })
	];

	extraConfigLua =
	  (builtins.readFile ./skkeleton.lua) + ''
	  vim.fn['skkeleton#config']({
              globalDictionaries = {'${pkgs.skkDictionaries.l}/share/skk/SKK-JISYO.L'},
          })
	  '';
    };
}
