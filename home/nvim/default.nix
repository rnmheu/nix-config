{ pkgs, lib, ... }:
{
  imports = [
    ./lsp.nix
    # ./theme.nix
    ./ddc.nix
    ./ddu.nix
#    ./skkeleton.nix
  ];

  programs.nixvim = {
    opts = {
      number = true;
      relativenumber = true;
    };
    colorschemes.catppuccin = {
      enable = true;
      settings.flavour = "latte";
    };
    clipboard = {
      register = "unnamedplus";
    };

    plugins.nvim-autopairs.enable = true;
    plugins.indent-blankline = {
        enable = true;
        settings = {
          indent.char = "│";
         };
#        debounce = 500;
    };

#    extraPlugins = with pkgs.vimPlugins; [
#      denops-vim
#      vim-sandwich
#    ];

#    extraConfigLua = ''
#        if vim.fn.has("wsl") == 1 then
#		vim.g.clipboard = {
#		  name = "win32yank",
#		  copy = {
#		    ["+"] = "win32yank.exe -i --crlf",
#		    ["*"] = "win32yank.exe -i --crlf",
#		  },
#		  paste = {
#		    ["+"] = "win32yank.exe -o --lf",
#		    ["*"] = "win32yank.exe -o --lf",
#		  },
#		  cache_enabled = 0,
#		}
#	end
#    '';
  };
}
