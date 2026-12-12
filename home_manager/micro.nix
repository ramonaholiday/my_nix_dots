{ pkgs, lib, ... }:
{
	programs.micro = {
		enable = true;
		settings = {
			color_scheme = "catppuccin_mocha";
		};
	};
}
