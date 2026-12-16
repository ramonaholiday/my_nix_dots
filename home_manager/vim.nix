{ pkgs, lib, ... }:
{
	programs.vim = {
		enable = true;
		settings = { };
		plugins = [
		pkgs.vimPlugins.auto-pairs
		];
	};
}
