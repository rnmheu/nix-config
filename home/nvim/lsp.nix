{ pkgs, ... }:
{
    programs.nixvim = {
        plugins.lsp = {
            enable = true;
            servers = {
                bashls.enable = true;
                clangd.enable = true;
                nixd.enable = true;
                ts_ls.enable = true;
                html.enable = true;
		marksman.enable = true;
                rust_analyzer = {
                    enable = true;
                    installCargo = true;
                    installRustc = true;
                };
            };
            keymaps.lspBuf = {
                "gd" = "definition";
                "gD" = "references";
                "gt" = "type_definition";
                "gi" = "implementation";
                "K" = "hover";
            };
        };
	plugins.lsp-lines.enable = true;
    };
}
