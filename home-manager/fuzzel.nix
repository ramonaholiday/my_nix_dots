{ pkgs, lib, ... }:
{
	programs.fuzzel = {
		enable = true;
		settings = {
			main = {
				icon-theme = "pkgs.papirus-icon-theme";
			};
			colors = {
				background = "1e1e2ebf";
			};
		};
	};
}
