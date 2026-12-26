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
  		edconfig = "cd ~/my_nixos_config && vim nixos/configuration.nix";
  		edflake = "cd ~/my_nixos_config && vim flake.nix";
  		edhome = "cd ~/my_nixos_config && vim home-manager/home.nix";
  		edhypr = "cd ~/my_nixos_config && vim home-manager/hyprland.nix";
  	};
  };
  
  programs.zsh = {
  	enable = true;
  	shellAliases = {
  		btw = "clear && hyfetch";
  		edconf = "cd ~/my_nixos_config && vim nixos/configuration.nix";
  		edflake = "cd ~/my_nixos_config && vim flake.nix";
  		edhome = "cd ~/my_nixos_config && vim home-manager/home.nix";
  		edhypr = "cd ~/my_nixos_config && vim home-manager/hyprland.nix";
  		mntsda1_0 = "mount /dev/sda1 /mount/point0";
  		mntsda1_1 = "mount /dev/sda1 /mount/point1";
  		mntsda1_2 = "mount /dev/sda1 /mount/point2";
  		mntsda1_3 = "mount /dev/sda1 /mount/point3";
  		rb = "cd ~/my_nixos_config && ./rebuild.nu -f";
                delgens = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations";
                lsgens = "sudo nix-env --profile /nix/var/nix/profiles/system --list-generations";
                pff = "poweroff";
                start = "hyprland";
                xopen = "xdg-open";
  	};
  initContent = ''
  	PROMPT=""$'\n'" %~ "$'\n'" > "
  	fortune | cowsay -f tux
  '';
  	#zprof.enable = true;
  };
  
  imports = [
  	#./anyrun.nix
  	./vim.nix
  	./fastfetch.nix
  	./fuzzel.nix
  	./hyprland.nix
  	./themes.nix
        ./kitty.nix
        ./noctalia1.nix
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
