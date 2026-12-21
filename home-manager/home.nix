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
  		edconfig = "cd ~/my_nix_dots && micro nixos/configuration.nix";
  		edflake = "cd ~/my_nix_dots && micro flake.nix";
  		edhome = "cd ~/my_nix_dots && micro home-manager/home.nix";
  		edhypr = "cd ~/my_nix_dots && micro home-manager/hyprland.nix";
  	};
  };
  
  programs.zsh = {
  	enable = true;
  	shellAliases = {
  		btw = "clear && hyfetch";
  		cd = "z";
  		edconf = "cd ~/my_nix_dots && micro nixos/configuration.nix";
  		edflake = "cd ~/my_nix_dots && micro flake.nix";
  		edhome = "cd ~/my_nix_dots && micro home-manager/home.nix";
  		edhypr = "cd ~/my_nix_dots && micro home-manager/hyprland.nix";
  		mntsda1_0 = "mount /dev/sda1 /mount/point0";
  		mntsda1_1 = "mount /dev/sda1 /mount/point1";
  		mntsda1_2 = "mount /dev/sda1 /mount/point2";
  		mntsda1_3 = "mount /dev/sda1 /mount/point3";
  		rnu = "cd ~/my_nix_dots && ./rebuild.nu";
  		xopen = "xdg-open";
  	};
  initContent = ''
  	PROMPT=""$'\n'" %~ "$'\n'" > "
  	figlet -m smushmode zsh
  	cowsay -f tux Welcome to Zsh!
  '';
  	#zprof.enable = true;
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
