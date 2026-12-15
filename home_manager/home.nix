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
  		edit-home = "cd ~/my_nix_dots && micro home_manager/home.nix";
  		edit-hypr = "cd ~/my_nix_dots && micro home_manager/hypr.nix";
  	};
  initExtra = ''
  	export PS1=' \w $ '
  	toilet --gay NixOS
  '';
  };
  imports = [
  	./anyrun.nix
  	./alacritty.nix
  	./fastfetch.nix
  	./hypr.nix
  	./kitty.nix
  	./micro.nix
  ];
  services.hyprpolkitagent.enable = true;
  home.keyboard = null;
}
