{ pkgs, lib, inputs, hy3, ... }:

{
	wayland.windowManager.hyprland = {
		enable = true;
		configType = "lua";
		plugins = [];
		xwayland.enable = true;
		settings = {
			"$mod" = {
				_var = "SUPER";
			};
			"term" = {
				_var = "kitty";
			};
			"runner" = {
				_var = "anyrun";
			};
			"screenshotter" = {
			    _var = "hyprshot --mode region --clipboard-only";
			};
			bind = [
			    "mod, left, movefocus, l"
			    "mod, right, movefocus, r"
			    "mod, up, movefocus, u"
			    "mod, down, movefocus, d"
			    
			    "mod SHIFT, left, movewindow, l"
			    "mod SHIFT, right, movewindow, r"
			    "mod SHIFT, up, movewindow, u"
			    "mod SHIFT, down, movewindow, d"
			    
			    "mod CONTROL_L, left, resizeactive, -40 0"
			    "mod CONTROL_L, right, resizeactive, 40 0"
			    "mod CONTROL_L, up, resizeactive, 0 40"
			    "mod CONTROL_L, down, resizeactive, 0 -40"

			    "mod, T, exec, term"
			    "mod, F, togglefloating"
			    "mod SHIFT, F, fullscreen"
			    "mod, R, exec, runner"
			    "mod ALT, exec, screenshotter"
			    "mod, Q, killactive"
			] ++ (
				builtins.concatLists (
				            builtins.genList (
				              i: let
				                ws = i + 1;
				              in [
				                "mod, code:1${toString i}, workspace, ${toString ws}"
				                "mod SHIFT, code:1${toString i}, movetoworkspacesilent, ${toString ws}"
				              ]
				            )
				            9
				          )
			);
			env = [
				"HYPRCURSOR_SIZE,24"
				"XCURSOR_SIZE,24"
			];
			input = {
				kb_layout = [
					"us, ro"
				];
			};
			exec_cmd = [
				"noctalia"
			];
		};
	};
}
