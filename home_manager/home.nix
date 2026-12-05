{pkgs, ...}:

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
  		edit-config = "cd ~/my_nix_dots && sudo micro nixos/configuration.nix";
  		edit-flake = "cd ~/my_nix_dots && sudo micro flake.nix";
  		edit-home = "cd ~/my_nix_dots && sudo micro home_manager/home.nix";
  		
  	};
  };
}
