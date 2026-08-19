{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    autocd = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
    	cat = "bat";
#	ls = "eza";
	grep = "rg";
    };
    oh-my-zsh = {
      enable = true;
      theme = "cypher";
    };
  };
}
