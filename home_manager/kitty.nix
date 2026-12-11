{ pkgs, lib, ... }:
{
	programs.kitty = {
		enable = true;
		settings = {
			background_opacity = 0.75;
			cursor_shape = "beam";
			cursor_trail = 1;
			confirmconfirm_os_window_close = 0;
			mouse_hide_wait = "-1.0";
			font_family = "Iosevka Nerd Font Mono";
		};
	};
}
