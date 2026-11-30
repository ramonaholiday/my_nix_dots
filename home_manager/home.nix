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
  	};
  };
}
