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
                name = "ddu.vim";
                owner = "Shougo";
                rev = "597b77e7f7e6dafd0ca43f7f9077560dc960c382";
                sha256 = "07dinfwrkss6480hcfksijg8264v0k49xgm24k3r7n9kpqpfwpmg";
            })
            (buildVimPlugin {
                name = "ddu-filter-matcher_substring";
                owner = "Shougo";
                rev = "01eae40a1aedec5093d6b20f48441acc8bc4436c";
                sha256 = "0f9jyljv3cp9ri2g9amspa9hffq5hvpb4szhbgh93a19pcm5l68s";
            })
            (buildVimPlugin {
                name = "ddu-kind-file";
                owner = "Shougo";
                rev = "1e2c19a5dff55e71c1e3a7c65897350cd56b1333";
                sha256 = "0mdwrf45nhrbwvh1z2h6j1mmnccbfclgfb59d4b413w8j9xmkgp4";
            })
            (buildVimPlugin {
                name = "ddu-source-file_rec";
                owner = "Shougo";
                rev = "e4cd38a167bebca453f7244d999267ce66814b1b";
                sha256 = "0dm96bsb4f6akvyicgcdwxm87fzbmhigswaz0c0w89ni5bralvpi";
            })
            (buildVimPlugin {
                name = "ddu-ui-ff";
                owner = "Shougo";
                rev = "1463a686582f95879afe5be1e181a07aead6536b";
                sha256 = "0699zqgbq3dx3f9819dfyj45vx44zh64wi1bnyb38v354cbgg2vr";
            })
        ];

        extraConfigLua = (builtins.readFile ./ddu.lua);
    };
}
