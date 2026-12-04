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
  profileExtra = ''
  	if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
  		exec uwsm start -S hyprland-uwsm.desktop
  	fi
  '';
  wayland.windowManager.hyprland = {
      systemd.enable = false;
    };
}
