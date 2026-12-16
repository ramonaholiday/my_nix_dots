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
  		edit-config = "cd ~/my_nix_dots && vim nixos/configuration.nix";
  		edit-flake = "cd ~/my_nix_dots && vim flake.nix";
  		edit-home = "cd ~/my_nix_dots && vim home_manager/home.nix";
  		edit-hypr = "cd ~/my_nix_dots && vim home_manager/hypr.nix";
  	};
  initExtra = ''
  	export PS1=' \w $ '
  	toilet NixOS
  '';
  };
  imports = [
  	./anyrun.nix
  	./fastfetch.nix
  	./hypr.nix
  	./kitty.nix
  	./micro.nix
	./vim.nix
  ];
  services.hyprpolkitagent.enable = true;
}
