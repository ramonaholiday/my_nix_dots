{ inputs, pkgs, ... }:

{

  programs.git = {
      enable = true;
      settings.user.name = "Ramona";
      settings.user.email = "ramona@git.com";
  };
  
  programs.bash = {
  	enable = true;
  	shellAliases = {
  		btw = "clear && hyfetch";
  		edit-config = "cd ~/my_nix_dots && micro nixos/configuration.nix";
  		edit-flake = "cd ~/my_nix_dots && micro flake.nix";
  		edit-home = "cd ~/my_nix_dots && micro home-manager/home.nix";
  		edit-hypr = "cd ~/my_nix_dots && micro home-manager/hypr.nix";
  	};
  initExtra = ''
  	export PS1=' \w $ '
  	figlet -m smushmode bash
  	cowsay Welcome to Bash!
  '';
  };
  
  programs.zsh = {
  	enable = true;
  	shellAliases = {
  		btw = "clear && hyfetch";
  		edit-config = "cd ~/my_nix_dots && micro nixos/configuration.nix";
  		edit-flake = "cd ~/my_nix_dots && micro flake.nix";
  		edit-home = "cd ~/my_nix_dots && micro home-manager/home.nix";
  		edit-hypr = "cd ~/my_nix_dots && micro home-manager/hyprland.nix";
  		cd = "z";
  	};
  initContent = ''
  	PROMPT=" 󱄅  %~ "$'\n'" > "
  	eval "$(starship init zsh)"
  	cowsay -f tux Welcome to Zsh!
  '';
  	#PROMPT=" %~ "$'\n'" > "
  	#figlet -m smushmode zsh
  };
  
  imports = [
  	#./anyrun.nix
  	./fastfetch.nix
  	./fuzzel.nix
  	./hyprland.nix
  	./kitty.nix
  	./micro.nix
  	./themes.nix
	./vim.nix
  ];
  
  services.hyprpolkitagent.enable = true;

  home.pointerCursor = {
  	enable = true;
  };

  gtk = {
  	iconTheme = {
  		package = with pkgs; [
  			pkgs.papirus-icon-theme
  		];
  	};
  };

}
