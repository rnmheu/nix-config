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
                name = "ddc.vim";
                owner = "Shougo";
                rev = "b035d309a402c5c2e89ad7b0e451e9d8c9d7b1aa";
                sha256 = "010mkw8jy6gy9pq6v2fg8yp6sygkf0vmszhwpzvnqqpw6jslm2mr";
            })
            (buildVimPlugin {
                name = "denops-signature_help";
                owner = "matsui54";
                rev = "f56884f3eed5af6c13cc414a092ce05ca9ad2612";
                sha256 = "04n673ywk9g177sy4rj4l863nw1hbhpxpp1zaw2l2k967ni0jpp5";
            })
            (buildVimPlugin {
                name = "denops-popup-preview.vim";
                owner = "matsui54";
                rev = "e2c967a02f18e5f3a00b3ea216d6f7d3dcaf9d82";
                sha256 = "0q2dd135jvqkqjc4gkvh255mpx0n4hkwfizrgryf29kz0hqkby64";
            })
            (buildVimPlugin {
                name = "ddc-source-lsp";
                owner = "Shougo";
                rev = "f25867c80c4ebab19ce4d9d32d85aabd646c8d56";
                sha256 = "17z2dnk0jfl2q0yci6h9484zwjdpgzqhjgjw34nwnr3l4kh9rjkb";
            })
            (buildVimPlugin {
                name = "ddc-source-around";
                owner = "Shougo";
                rev = "277b926fdb3b642572cc756d52a42f18ac7c6059";
                sha256 = "0yd7i9j7gqvxsjqwralxv5815yqw61xzcglcxqr86cy3xayzb974";
            })
            (buildVimPlugin {
                name = "ddc-ui-native";
                owner = "Shougo";
                rev = "7b946489962453c485b894c18dd8e81057dd8098";
                sha256 = "0zzpikl6426w33awfgk2klcpnxbcy2b30iyw7sykcnvvyb3d9s57";
            })
	    (buildVimPlugin {
	        name = "ddc-ui-pum";
		owner = "Shougo";
		rev = "0679df221520576d07add3cf4219d478db110801";
		sha256 = "0rdvhynlxi2l362cz0am1g71kl5y1psngar8nwfqb4faifx4m978";
	    })
	    (buildVimPlugin {
	    	name = "pum.vim";
		owner = "Shougo";
		rev = "e26a0c74a9ac33036a8387aedc96aac106870966";
		sha256 = "1v6azcy47m7vx36r9pzqjz7hghhmaclszlbkfysaa7ym1s98vmwv";
	    })
            (buildVimPlugin {
                name = "ddc-fuzzy";
                owner = "tani";
                rev = "095bc2c1dd1fb9ee4d35a2dbd3094f7346ac9594";
                sha256 = "1fgp4k3974jvh0zw3fmjj6hkah7dsdyp9ip87zli58blkqbq371l";
            })
	];

        extraConfigLua = (builtins.readFile ./ddc.lua);
    };
}
