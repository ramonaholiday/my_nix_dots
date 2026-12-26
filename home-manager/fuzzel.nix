{ pkgs, lib, ... }:
{
	programs.fuzzel = {
		enable = true;
		settings = {
			main = {
				icon_theme = "pkgs.papirus-icon-theme";
			};
			colors = {
				background = "1e1e2ebf";
			};
		};
	};
}
