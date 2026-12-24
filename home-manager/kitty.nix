{ pkgs, lib, ... }:
{
	programs.kitty = {
		enable = true;
		settings = {
			background_opacity = 0.75;
			cursor_blink_interval = "0";
			cursor_shape = "beam";
			cursor_shape_unfocused = "unchanged";
                        #cursor_trail = 1;
			confirm_os_window_close = 0;
			mouse_hide_wait = "-1.0";
			font_family = "Iosevka Nerd Font Mono";
			foreground = "#cdd6f4";
			background = "#1e1e2e";
			color0 = "#414868";
			color1 = "#f7768e";
			color2 = "#73daca";
			color3 = "#e0af68";
			color4 = "#7aa2f7";
			color5 = "#f6aab7";
			color6 = "#7dcfff";
			color8 = "#414868";
			color7 = "#c0caf5";
			color9 = "#f7768e";
			color10 = "#73daca";
			color11 = "#e0af68";
			color12 = "#7aa2f7";
			color13 = "#f6aab7";
			color14 = "#7dcfff";
			color15 = "#c0caf5";
			text_fg_override_threshold = "4.5 ratio";
			shell = "zsh";
		};
	};
}
