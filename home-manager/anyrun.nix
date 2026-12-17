{ pkgs, lib, ... }:
{
	programs.anyrun = {
		enable = true;
		config = {
			closeOnClick = true;
			plugins = [
				"${pkgs.anyrun}/lib/libapplications.so"
				"${pkgs.anyrun}/lib/libwebsearch.so"
				"${pkgs.anyrun}/lib/libsymbols.so"
				"${pkgs.anyrun}/lib/librink.so"
			];
		};
	};
}
