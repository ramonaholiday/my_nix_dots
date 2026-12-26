{ pkgs, lib, ... }:
{
	programs.fuzzel = {
		enable = true;
		settings = {
			main = {
				icons-enabled = "no";
			};
			colors = {
				background = "1e1e2ebf";
			};
		};
	};
}
