{ pkgs, lib, ... }:
{
	programs.noctalia = {
	            	      enable = true;
	            	
	            	      settings = {
	            	        "brightness" = {
	            	          "minimum_brightness" = 0;
	            	          "scheduled_day_brightness" = 1;
	            	          "scheduled_night_brightness" = 0.5;
	            	          "sync_all_monitors" = false;
	            	          "enable_ddcutil" = false;
	            	          "enable_scheduled_brightness" = false;
	            	          "ignore_mmids" = [];
	            	        };
	            	        "control_center" = {
	            	          "hidden_tabs" = [];
	            	          "show_session_button" = true;
	            	          "sidebar" = "full";
	            	          "show_avatar_border" = true;
	            	          "show_shortcut_labels" = true;
	            	          "sidebar_section" = "full";
	            	          "width" = 700;
	            	          "calendar" = {
	            	            "show_events_location" = false;
	            	            "show_week_numbers" = true;
	            	            "hide_past_events" = false;
	            	            "past_events_threshold_minutes" = 30;
	            	            "show_events_card" = false;
	            	          };
	            	          "media" = {
	            	            "show_visualizer" = true;
	            	          };
	            	          "shortcuts" = [
	            	            {
	            	              "type" = "wifi";
	            	            }
	            	            {
	            	              "type" = "bluetooth";
	            	            }
	            	            {
	            	              "type" = "caffeine";
	            	            }
	            	            {
	            	              "type" = "nightlight";
	            	            }
	            	            {
	            	              "type" = "notification";
	            	            }
	            	            {
	            	              "type" = "power_profile";
	            	            }
	            	          ];
	            	        };
	            	        "keybinds" = {
	            	          "category_next" = [
	            	            "Ctrl+Tab"
	            	          ];
	            	          "category_previous" = [
	            	            "Ctrl+Shift+ISO_Left_Tab"
	            	          ];
	            	          "copy" = [
	            	            "Ctrl+c"
	            	          ];
	            	          "delete" = [
	            	            "Delete"
	            	          ];
	            	          "left" = [
	            	            "Left"
	            	          ];
	            	          "save" = [
	            	            "Ctrl+s"
	            	          ];
	            	          "select_all" = [
	            	            "Ctrl+a"
	            	          ];
	            	          "tab_previous" = [
	            	            "Shift+ISO_Left_Tab"
	            	          ];
	            	          "cancel" = [
	            	            "Escape"
	            	          ];
	            	          "down" = [
	            	            "Down"
	            	          ];
	            	          "right" = [
	            	            "Right"
	            	          ];
	            	          "tab_next" = [
	            	            "Tab"
	            	          ];
	            	          "up" = [
	            	            "Up"
	            	          ];
	            	          "validate" = [
	            	            "Return"
	            	            "KP_Enter"
	            	            "space"
	            	          ];
	            	        };
	            	        "nightlight" = {
	            	          "temperature_night" = 4000;
	            	          "enabled" = false;
	            	          "force" = false;
	            	          "temperature_day" = 6500;
	            	        };
	            	        "plugin_settings" = {};
	            	        "wallpaper" = {
	            	          "directory" = "";
	            	          "directory_dark" = "";
	            	          "directory_light" = "";
	            	          "edge_smoothness" = 0.30000001192092896;
	            	          "fill_color" = "";
	            	          "fill_mode" = "crop";
	            	          "per_monitor_directories" = false;
	            	          "sync_transitions" = true;
	            	          "enabled" = true;
	            	          "transition" = [
	            	            "fade"
	            	            "wipe"
	            	            "disc"
	            	            "stripes"
	            	            "zoom"
	            	            "honeycomb"
	            	            "vortex"
	            	            "pixel"
	            	            "diamond"
	            	            "golden"
	            	            "melt"
	            	            "crt"
	            	          ];
	            	          "transition_duration" = 1500;
	            	          "transition_on_startup" = false;
	            	          "automation" = {
	            	            "order" = "random";
	            	            "pause_on_fullscreen" = false;
	            	            "recursive" = false;
	            	            "enabled" = false;
	            	            "interval_seconds" = 1800;
	            	          };
	            	        };
	            	        "bluetooth" = {
	            	          "connect_when_enabled" = false;
	            	          "connection_notifications" = false;
	            	        };
	            	        "location" = {
	            	          "sunrise" = "";
	            	          "sunset" = "";
	            	          "address" = "";
	            	          "auto_locate" = false;
	            	          "custom_schedule" = false;
	            	        };
	            	        "calendar" = {
	            	          "event_time_format" = "%H:%M";
	            	          "refresh_minutes" = 15;
	            	          "reminders" = {
	            	            "all_day_digest_time" = "09:00";
	            	            "default_lead_minutes" = 10;
	            	            "enabled" = true;
	            	            "use_event_reminders" = true;
	            	          };
	            	          "dedupe_events" = false;
	            	          "dedupe_ignore_patterns" = [];
	            	          "enabled" = false;
	            	          "event_date_format" = "%A %e %B";
	            	        };
	            	        "hooks" = {
	            	          "wifi_enabled" = [];
	            	          "battery_percentage_changed" = [];
	            	          "bluetooth_disabled" = [];
	            	          "battery_discharging" = [];
	            	          "colors_changed" = [];
	            	          "power_profile_changed" = [];
	            	          "rebooting" = [];
	            	          "battery_plugged" = [];
	            	          "logging_out" = [];
	            	          "session_locked" = [];
	            	          "session_unlocked" = [];
	            	          "theme_mode_changed" = [];
	            	          "wallpaper_changed" = [];
	            	          "battery_charging" = [];
	            	          "bluetooth_enabled" = [];
	            	          "shutting_down" = [];
	            	          "started" = [];
	            	          "wifi_disabled" = [];
	            	        };
	            	        "notification" = {
	            	          "layer" = "overlay";
	            	          "max_visible" = 0;
	            	          "offset_x" = 20;
	            	          "offset_y" = 8;
	            	          "show_app_name" = true;
	            	          "collapse_on_dismiss" = true;
	            	          "follow_focused_output" = false;
	            	          "group_by_app" = true;
	            	          "show_progress_bar" = true;
	            	          "width" = 360;
	            	          "border_color" = "outline_variant";
	            	          "border_width" = 1;
	            	          "history_retention_hours" = 0;
	            	          "keep_dismissed_in_history" = true;
	            	          "newest_on_edge" = false;
	            	          "show_actions" = true;
	            	          "background_opacity" = 0.9700000286102295;
	            	          "border" = true;
	            	          "position" = "top_right";
	            	          "scale" = 1;
	            	          "monitors" = [];
	            	          "colorize_icons" = false;
	            	          "enable_daemon" = true;
	            	        };
	            	        "weather" = {
	            	          "effects" = true;
	            	          "enabled" = true;
	            	          "refresh_minutes" = 30;
	            	          "unit" = "metric";
	            	        };
	            	        "bar" = {
	            	          "order" = [
	            	            "default"
	            	          ];
	            	          "default" = {
	            	            "auto_hide_delay_ms" = 0;
	            	            "border_width" = 1;
	            	            "capsule_fill" = "surface_container";
	            	            "compositor_blur" = true;
	            	            "font_scale" = 1;
	            	            "margin_opposite_edge" = 0;
	            	            "show_on_workspace_switch" = true;
	            	            "smart_auto_hide" = false;
	            	            "auto_hide_reserve_space" = true;
	            	            "border" = "primary";
	            	            "capsule" = true;
	            	            "hover_highlight" = true;
	            	            "panel_overlap" = 0;
	            	            "radius_top_right" = 0;
	            	            "thickness" = 30;
	            	            "dead_zone" = {
	            	              "click_through" = false;
	            	            };
	            	            "capsule_opacity" = 1;
	            	            "capsule_thickness" = 0.6700000166893005;
	            	            "color" = "primary";
	            	            "margin_edge" = 0;
	            	            "capsule_border_width" = 1;
	            	            "capsule_radius" = 8;
	            	            "enabled" = true;
	            	            "font_family" = "Iosevka NFM";
	            	            "font_weight" = 500;
	            	            "position" = "top";
	            	            "start" = [
	            	              "group:g3"
	            	              "group:g1"
	            	            ];
	            	            "capsule_border" = "on_primary_container";
	            	            "contact_shadow" = false;
	            	            "radius_bottom_left" = 10;
	            	            "capsule_group" = [
	            	              {
	            	                "members" = [
	            	                  "color_picker"
	            	                  "screenshot"
	            	                  "keyboard_layout"
	            	                  "notifications"
	            	                  "clipboard"
	            	                  "network"
	            	                  "bluetooth"
	            	                  "volume"
	            	                ];
	            	                "padding" = 6;
	            	                "widget_spacing" = 5;
	            	                "accordion" = false;
	            	                "border" = "primary";
	            	                "border_width" = 1;
	            	                "enabled" = true;
	            	                "id" = "g2";
	            	                "opacity" = 1;
	            	                "radius" = 8;
	            	                "accordion_direction" = "end";
	            	                "fill" = "surface_container";
	            	              }
	            	              {
	            	                "accordion_direction" = "end";
	            	                "border" = "primary";
	            	                "members" = [
	            	                  "workspaces"
	            	                  "active_window"
	            	                ];
	            	                "padding" = 3;
	            	                "accordion" = false;
	            	                "border_width" = 1;
	            	                "enabled" = true;
	            	                "fill" = "surface_container";
	            	                "id" = "g1";
	            	                "opacity" = 1;
	            	              }
	            	              {
	            	                "border" = "on_primary_container";
	            	                "enabled" = true;
	            	                "fill" = "surface_container";
	            	                "members" = [
	            	                  "launcher"
	            	                ];
	            	                "opacity" = 1;
	            	                "padding" = 3;
	            	                "radius" = 8;
	            	                "accordion" = false;
	            	                "accordion_direction" = "end";
	            	                "border_width" = 1;
	            	                "id" = "g3";
	            	              }
	            	            ];
	            	            "background_opacity" = 0.7999999523162842;
	            	            "concave_edge_corners" = true;
	            	            "end" = [
	            	              "tray"
	            	              "group:g2"
	            	              "session"
	            	            ];
	            	            "radius" = 10;
	            	            "reserve_space" = true;
	            	            "show_tooltip" = true;
	            	            "widget_spacing" = 5;
	            	            "layer" = "top";
	            	            "margin_ends" = 0;
	            	            "padding" = 7;
	            	            "radius_bottom_right" = 10;
	            	            "radius_top_left" = 0;
	            	            "scale" = 1;
	            	            "shadow" = false;
	            	            "auto_hide" = false;
	            	            "capsule_padding" = 3;
	            	            "center" = [
	            	              "clock"
	            	            ];
	            	          };
	            	        };
	            	        "desktop_widgets" = {
	            	          "enabled" = false;
	            	          "schema_version" = 2;
	            	          "grid" = {
	            	            "major_interval" = 4;
	            	            "visible" = true;
	            	            "cell_size" = 16;
	            	          };
	            	        };
	            	        "storage" = {
	            	          "key_source" = "secret-service";
	            	          "key_file" = "";
	            	        };
	            	        "system" = {
	            	          "monitor" = {
	            	            "disk_poll_seconds" = 10;
	            	            "disk_used_pct_activity_threshold" = 80;
	            	            "disk_used_pct_critical_threshold" = 95;
	            	            "ram_pct_activity_threshold" = 60;
	            	            "swap_pct_critical_threshold" = 80;
	            	            "cpu_freq_activity_threshold" = 2.5;
	            	            "cpu_freq_critical_threshold" = 4.5;
	            	            "disk_used_critical_threshold" = 95;
	            	            "gpu_poll_seconds" = 5;
	            	            "cpu_poll_seconds" = 2;
	            	            "gpu_vram_critical_threshold" = 90;
	            	            "cpu_temp_critical_threshold" = 85;
	            	            "memory_poll_seconds" = 2;
	            	            "net_rx_activity_threshold" = 1;
	            	            "gpu_usage_critical_threshold" = 95;
	            	            "cpu_temp_activity_threshold" = 60;
	            	            "cpu_usage_activity_threshold" = 50;
	            	            "disk_free_activity_threshold" = 80;
	            	            "disk_free_critical_threshold" = 95;
	            	            "gpu_usage_activity_threshold" = 50;
	            	            "net_tx_critical_threshold" = 50;
	            	            "swap_pct_activity_threshold" = 20;
	            	            "cpu_usage_critical_threshold" = 90;
	            	            "disk_used_activity_threshold" = 80;
	            	            "enabled" = true;
	            	            "gpu_temp_activity_threshold" = 60;
	            	            "ram_pct_critical_threshold" = 90;
	            	            "cpu_temp_sensor_path" = "";
	            	            "disk_free_pct_critical_threshold" = 95;
	            	            "gpu_vram_activity_threshold" = 50;
	            	            "net_tx_activity_threshold" = 1;
	            	            "disk_free_pct_activity_threshold" = 80;
	            	            "gpu_temp_critical_threshold" = 85;
	            	            "net_rx_critical_threshold" = 50;
	            	            "network_poll_seconds" = 3;
	            	          };
	            	        };
	            	        "widget" = {
	            	          "lock_keys" = {
	            	            "display" = "short";
	            	            "hide_when_off" = false;
	            	            "show_caps_lock" = true;
	            	            "show_num_lock" = true;
	            	            "show_scroll_lock" = false;
	            	            "type" = "lock_keys";
	            	          };
	            	          "network_rx" = {
	            	            "stat" = "net_rx";
	            	            "type" = "sysmon";
	            	          };
	            	          "spacer" = {
	            	            "interactive" = false;
	            	            "type" = "spacer";
	            	          };
	            	          "temp" = {
	            	            "stat" = "cpu_temp";
	            	            "type" = "sysmon";
	            	          };
	            	          "active_window" = {
	            	            "max_length" = 800;
	            	            "min_length" = 0;
	            	            "show_empty_label" = true;
	            	            "title_scroll" = "none";
	            	            "type" = "active_window";
	            	            "display" = "text_only";
	            	            "empty_label" = "Noctalia Shell";
	            	            "icon_size" = 16;
	            	          };
	            	          "output_volume" = {
	            	            "device" = "output";
	            	            "type" = "volume";
	            	          };
	            	          "ram" = {
	            	            "stat" = "ram_used";
	            	            "type" = "sysmon";
	            	          };
	            	          "date" = {
	            	            "format" = "{:%a %d %b}";
	            	            "type" = "clock";
	            	          };
	            	          "input_volume" = {
	            	            "device" = "input";
	            	            "type" = "volume";
	            	          };
	            	          "workspaces" = {
	            	            "focused_color" = "secondary";
	            	            "occupied_color" = "primary";
	            	            "show_glyph" = false;
	            	            "style" = "focus_hint";
	            	            "type" = "workspaces";
	            	            "capsule_border_width" = 2;
	            	            "capsule_padding" = 0;
	            	            "empty_color" = "primary";
	            	          };
	            	          "cpu" = {
	            	            "stat" = "cpu_usage";
	            	            "type" = "sysmon";
	            	          };
	            	          "keyboard_layout" = {
	            	            "hide_when_single_layout" = false;
	            	            "type" = "keyboard_layout";
	            	          };
	            	          "media" = {
	            	            "min_length" = 0;
	            	            "rotate_album_art" = true;
	            	            "title_scroll" = "none";
	            	            "type" = "media";
	            	            "art_size" = 16;
	            	            "circular_album_art" = true;
	            	            "max_length" = 800;
	            	          };
	            	          "network" = {
	            	            "show_label" = false;
	            	            "type" = "network";
	            	          };
	            	          "network_tx" = {
	            	            "stat" = "net_tx";
	            	            "type" = "sysmon";
	            	          };
	            	          "session" = {
	            	            "capsule_border" = "on_primary";
	            	            "capsule_fill" = "on_error_container";
	            	            "color" = "on_primary";
	            	            "icon_color" = "on_primary";
	            	            "type" = "session";
	            	          };
	            	          "clock" = {
	            	            "capsule_radius" = "auto";
	            	            "format" = "{:%b %d, %H:%M}";
	            	            "type" = "clock";
	            	            "vertical_format" = "{:%H%n%M}";
	            	          };
	            	          "launcher" = {
	            	            "glyph" = "grid-dots";
	            	            "type" = "launcher";
	            	          };
	            	        };
	            	        "audio" = {
	            	          "application_volume_sinks" = [];
	            	          "enable_overdrive" = false;
	            	          "enable_sounds" = true;
	            	          "sound_theme" = "freedesktop";
	            	          "sound_volume" = 0.5;
	            	          "spectrum_frame_rate" = 60;
	            	          "colorize_icons" = false;
	            	          "enable_notification_sounds" = true;
	            	          "enable_power_sounds" = true;
	            	          "enable_screenshot_sounds" = true;
	            	          "enable_volume_sounds" = true;
	            	        };
	            	        "idle" = {
	            	          "behavior" = {
	            	            "lock" = {
	            	              "resume_command" = "";
	            	              "timeout" = 600;
	            	              "action" = "lock";
	            	              "command" = "";
	            	              "enabled" = false;
	            	              "locked_timeout" = 0;
	            	            };
	            	            "lock-and-suspend" = {
	            	              "action" = "lock_and_suspend";
	            	              "command" = "";
	            	              "enabled" = false;
	            	              "locked_timeout" = 0;
	            	              "resume_command" = "";
	            	              "timeout" = 900;
	            	            };
	            	            "screen-off" = {
	            	              "timeout" = 660;
	            	              "action" = "screen_off";
	            	              "command" = "";
	            	              "enabled" = false;
	            	              "locked_timeout" = 0;
	            	              "resume_command" = "";
	            	            };
	            	          };
	            	          "behavior_order" = [
	            	            "lock"
	            	            "screen-off"
	            	            "lock-and-suspend"
	            	          ];
	            	          "pre_action_fade_seconds" = 2;
	            	        };
	            	        "lockscreen_widgets" = {
	            	          "enabled" = false;
	            	          "schema_version" = 2;
	            	          "widget_order" = [
	            	            "lockscreen-login-box@eDP-1"
	            	          ];
	            	          "grid" = {
	            	            "visible" = true;
	            	            "cell_size" = 16;
	            	            "major_interval" = 4;
	            	          };
	            	          "widget" = {
	            	            "lockscreen-login-box@eDP-1" = {
	            	              "output" = "eDP-1";
	            	              "placement_width" = 1920;
	            	              "rotation" = 0;
	            	              "box_height" = 196;
	            	              "cx" = 960;
	            	              "cy" = 898;
	            	              "placement_height" = 1080;
	            	              "type" = "login_box";
	            	              "settings" = {
	            	                "background_radius" = 12;
	            	                "input_opacity" = 1;
	            	                "input_radius" = 6;
	            	                "layout" = "regular";
	            	                "show_caps_lock" = true;
	            	                "show_session_buttons" = true;
	            	                "show_weather" = true;
	            	                "center_password_text" = false;
	            	                "show_media_controls" = true;
	            	                "show_password_reveal" = true;
	            	                "show_unlock_hint" = true;
	            	                "show_keyboard_layout" = true;
	            	                "show_login_button" = true;
	            	                "show_media" = true;
	            	                "background_color" = "surface_container";
	            	                "background_opacity" = 0.88;
	            	              };
	            	              "box_width" = 810;
	            	              "enabled" = true;
	            	            };
	            	          };
	            	        };
	            	        "accessibility" = {
	            	          "font_scale" = 1;
	            	          "high_contrast" = false;
	            	          "ui_scale" = 1;
	            	        };
	            	        "battery" = {
	            	          "warning_threshold" = 10;
	            	        };
	            	        "hot_corners" = {
	            	          "top_left" = {
	            	            "action" = "launcher";
	            	            "command" = "";
	            	          };
	            	          "top_right" = {
	            	            "action" = "none";
	            	            "command" = "";
	            	          };
	            	          "delay_ms" = 50;
	            	          "enabled" = true;
	            	          "bottom_left" = {
	            	            "action" = "none";
	            	            "command" = "";
	            	          };
	            	          "bottom_right" = {
	            	            "action" = "none";
	            	            "command" = "";
	            	          };
	            	        };
	            	        "osd" = {
	            	          "border" = true;
	            	          "background_opacity" = 0.9700000286102295;
	            	          "border_width" = 1;
	            	          "follow_focused_output" = false;
	            	          "monitors" = [];
	            	          "offset_x" = 20;
	            	          "offset_y" = 8;
	            	          "position_vertical" = "top_center";
	            	          "scale" = 1;
	            	          "enabled" = true;
	            	          "orientation" = "horizontal";
	            	          "kinds" = {
	            	            "keyboard_backlight" = true;
	            	            "lock_keys" = true;
	            	            "media_volume" = true;
	            	            "power_profile" = true;
	            	            "volume" = true;
	            	            "volume_input" = true;
	            	            "caffeine" = true;
	            	            "dnd" = true;
	            	            "volume_output" = true;
	            	            "privacy" = true;
	            	            "bluetooth" = true;
	            	            "brightness" = true;
	            	            "custom" = true;
	            	            "keyboard_layout" = true;
	            	            "media" = true;
	            	            "nightlight" = true;
	            	            "wifi" = true;
	            	          };
	            	          "border_color" = "outline_variant";
	            	          "hide_delay_ms" = 1400;
	            	          "position" = "top_center";
	            	        };
	            	        "backdrop" = {
	            	          "blur_intensity" = 0.5;
	            	          "enabled" = false;
	            	          "tint_intensity" = 0.30000001192092896;
	            	        };
	            	        "theme" = {
	            	          "builtin" = "Catppuccin";
	            	          "community_palette" = "Catppuccin Mocha Mauve-Lavender";
	            	          "custom_palette" = "";
	            	          "shell_mode" = "follow";
	            	          "wallpaper_scheme" = "m3-content";
	            	          "templates" = {
	            	            "enable_builtin_templates" = true;
	            	            "enable_community_templates" = true;
	            	            "builtin_ids" = [];
	            	            "community_ids" = [];
	            	          };
	            	          "mode" = "dark";
	            	          "pure_black_dark" = false;
	            	          "source" = "builtin";
	            	          "sync_color_scheme" = true;
	            	          "terminal_colors" = "palette";
	            	        };
	            	        "dock" = {
	            	          "radius_top_left" = 16;
	            	          "active_monitor_only" = false;
	            	          "concave_edge_corners" = false;
	            	          "icon_saturation" = 1;
	            	          "item_spacing" = 6;
	            	          "launcher_position" = "none";
	            	          "margin_edge" = 0;
	            	          "position" = "bottom";
	            	          "reserve_space" = true;
	            	          "active_scale" = 1;
	            	          "enabled" = false;
	            	          "launcher_custom_image" = "";
	            	          "launcher_icon" = "grid-dots";
	            	          "magnification" = true;
	            	          "active_opacity" = 1;
	            	          "border" = "outline_variant";
	            	          "cross_axis_padding" = 8;
	            	          "radius_top_right" = 16;
	            	          "shadow" = true;
	            	          "show_instance_count" = true;
	            	          "show_running" = true;
	            	          "radius" = 16;
	            	          "auto_hide" = false;
	            	          "auto_hide_reveal_delay_ms" = 250;
	            	          "inactive_opacity" = 0.8500000238418579;
	            	          "smart_auto_hide" = false;
	            	          "icon_size" = 48;
	            	          "launcher_custom_image_colorize" = false;
	            	          "radius_bottom_left" = 16;
	            	          "border_width" = 0;
	            	          "colorize_icons" = false;
	            	          "inactive_scale" = 0.8500000238418579;
	            	          "main_axis_padding" = 16;
	            	          "radius_bottom_right" = 16;
	            	          "show_dots" = false;
	            	          "background_opacity" = 0.8799999952316284;
	            	          "compositor_blur" = false;
	            	          "icon_shadow" = false;
	            	          "layer" = "top";
	            	          "magnification_scale" = 1.4500000476837158;
	            	          "margin_ends" = 0;
	            	          "pinned" = [
	            	            "kitty"
	            	            "librewolf"
	            	          ];
	            	        };
	            	        "lockscreen" = {
	            	          "wallpaper" = "";
	            	          "fingerprint" = true;
	            	          "tint_color" = "surface";
	            	          "allow_empty_password" = false;
	            	          "blur_intensity" = 0.5;
	            	          "blurred_desktop" = false;
	            	          "enabled" = true;
	            	          "lock_before_suspend" = true;
	            	          "monitors" = [];
	            	          "tint_intensity" = 0.30000001192092896;
	            	          "dnd" = false;
	            	          "edge_smoothness" = 0.30000001192092896;
	            	          "transition_duration" = 600;
	            	          "grace_period_seconds" = 0;
	            	          "transition" = [
	            	            "crt"
	            	          ];
	            	        };
	            	        "plugins" = {
	            	          "auto_update" = "all";
	            	          "enabled" = [];
	            	          "source" = [
	            	            {
	            	              "enabled" = true;
	            	              "kind" = "git";
	            	              "location" = "https://github.com/noctalia-dev/official-plugins";
	            	              "name" = "official";
	            	            }
	            	            {
	            	              "name" = "community";
	            	              "enabled" = true;
	            	              "kind" = "git";
	            	              "location" = "https://github.com/noctalia-dev/community-plugins";
	            	            }
	            	          ];
	            	        };
	            	        "shell" = {
	            	          "telemetry_enabled" = false;
	            	          "session" = {
	            	            "actions" = [
	            	              {
	            	                "lockscreen_shortcut" = "";
	            	                "command" = "";
	            	                "countdown_seconds" = 0;
	            	                "enabled" = true;
	            	                "glyph" = "";
	            	                "shortcut" = "1";
	            	                "variant" = "default";
	            	                "action" = "lock";
	            	                "label" = "";
	            	              }
	            	              {
	            	                "countdown_seconds" = 0;
	            	                "label" = "";
	            	                "enabled" = true;
	            	                "glyph" = "";
	            	                "lockscreen_shortcut" = "";
	            	                "shortcut" = "5";
	            	                "variant" = "destructive";
	            	                "action" = "shutdown";
	            	                "command" = "";
	            	              }
	            	              {
	            	                "countdown_seconds" = 0;
	            	                "enabled" = true;
	            	                "glyph" = "";
	            	                "lockscreen_shortcut" = "";
	            	                "shortcut" = "2";
	            	                "action" = "logout";
	            	                "label" = "";
	            	                "variant" = "default";
	            	                "command" = "";
	            	              }
	            	              {
	            	                "countdown_seconds" = 0;
	            	                "enabled" = true;
	            	                "command" = "";
	            	                "glyph" = "";
	            	                "label" = "";
	            	                "lockscreen_shortcut" = "";
	            	                "shortcut" = "4";
	            	                "variant" = "default";
	            	                "action" = "reboot";
	            	              }
	            	            ];
	            	            "grid" = true;
	            	            "grid_columns" = 2;
	            	            "show_shortcuts" = false;
	            	            "power" = {};
	            	          };
	            	          "shadow" = {
	            	            "alpha" = 0.550000011920929;
	            	            "direction" = "down";
	            	          };
	            	          "circular_avatar" = true;
	            	          "niri_overview_type_to_launch_enabled" = false;
	            	          "popup_borders" = true;
	            	          "readline_shortcuts" = false;
	            	          "settings_expand_all_groups" = false;
	            	          "show_location" = true;
	            	          "umbriel_audio_provider_enabled" = false;
	            	          "privacy" = {
	            	            "cam_filter_regex" = "";
	            	            "mic_filter_regex" = "";
	            	            "screen_filter_regex" = "";
	            	          };
	            	          "card_borders" = true;
	            	          "external_ip_enabled" = false;
	            	          "offline_mode" = false;
	            	          "screen_time_colorize_icons" = false;
	            	          "screenshot" = {
	            	            "annotate" = false;
	            	            "confirm_region" = false;
	            	            "format" = "png";
	            	            "pipe_command" = "";
	            	            "show_cursor" = false;
	            	            "show_region_dimensions" = true;
	            	            "delete_clears_clipboard" = true;
	            	            "region_border_width" = 2;
	            	            "region_dim_opacity" = 0.6499999761581421;
	            	            "show_region_hint" = true;
	            	            "skip_annotate_on_copy_save" = false;
	            	            "append_mode_suffix" = true;
	            	            "filename_pattern" = "";
	            	            "quality" = 90;
	            	            "region_modifier" = "none";
	            	            "remember_last_region" = false;
	            	            "save_to_file" = true;
	            	            "copy_to_clipboard" = true;
	            	            "directory" = "";
	            	            "freeze_screen" = true;
	            	            "pipe_to_command" = false;
	            	          };
	            	          "app_icon_source" = "desktop";
	            	          "font_family" = "Iosevka NFM";
	            	          "launch_apps_as_systemd_services" = false;
	            	          "launch_apps_custom_command" = "";
	            	          "greeter_sync" = {
	            	            "auto_sync" = false;
	            	          };
	            	          "keyboard_layout" = {};
	            	          "screen_corners" = {
	            	            "size" = 1;
	            	            "enabled" = false;
	            	          };
	            	          "clipboard_auto_paste" = "auto";
	            	          "corner_radius_scale" = 1;
	            	          "popup_shadows" = true;
	            	          "screen_time_enabled" = false;
	            	          "settings_show_advanced" = true;
	            	          "avatar_path" = "";
	            	          "clipboard_history_max_entries" = 100;
	            	          "date_format" = "%x, %A";
	            	          "niri_overview_close_on_launch_enabled" = false;
	            	          "password_style" = "default";
	            	          "launcher" = {
	            	            "provider_prefix" = "/";
	            	            "show_icons" = true;
	            	            "search_position" = "top";
	            	            "show_app_origin_indicator" = true;
	            	            "panels" = {
	            	              "ignored" = [
	            	                "polkit"
	            	                "setup-wizard"
	            	                "test"
	            	                "launcher"
	            	              ];
	            	            };
	            	            "show_app_actions" = false;
	            	            "categories" = true;
	            	            "category_icons_only" = true;
	            	            "colorize_icons" = false;
	            	            "fetch_exchange_rates" = true;
	            	            "show_navigation_labels" = true;
	            	            "show_settings_button" = true;
	            	            "sort_by_usage" = false;
	            	            "default_view" = "all";
	            	            "ignore_mouse" = false;
	            	            "layout" = "full";
	            	            "pinned" = [];
	            	            "show_session_button" = true;
	            	            "track_usage" = false;
	            	            "width" = 560;
	            	            "dmenu" = {};
	            	            "app_grid" = true;
	            	            "auto_paste" = "auto";
	            	            "compact" = false;
	            	          };
	            	          "window_switcher" = {
	            	            "show_count" = true;
	            	            "style" = "compact";
	            	            "colorize_icons" = true;
	            	            "current_workspace_only" = false;
	            	            "mru" = true;
	            	            "show_all_outputs" = true;
	            	            "show_app_icon" = true;
	            	            "show_caption" = true;
	            	          };
	            	          "clipboard_confirm_clear_history" = true;
	            	          "polkit_agent" = false;
	            	          "polkit_colorize_icons" = false;
	            	          "shared_gl_context" = true;
	            	          "time_format" = "{:%H:%M}";
	            	          "umbriel_overview_close_on_launch_enabled" = false;
	            	          "panel" = {
	            	            "transparency_mode" = "soft";
	            	            "open_near_click_control_center" = false;
	            	            "floating_layer" = "overlay";
	            	            "open_near_click_clipboard" = false;
	            	            "wallpaper_placement" = "attached";
	            	            "wallpaper_position" = "auto";
	            	            "border_color" = "outline_variant";
	            	            "borders" = true;
	            	            "launcher_position" = "auto";
	            	            "open_near_click_launcher" = false;
	            	            "polkit_placement" = "floating";
	            	            "clipboard_placement" = "floating";
	            	            "clipboard_position" = "center";
	            	            "control_center_placement" = "floating";
	            	            "control_center_position" = "auto";
	            	            "launcher_placement" = "floating";
	            	            "list_item_background" = false;
	            	            "polkit_position" = "center";
	            	            "wallpaper_show_names" = true;
	            	            "border_width" = 0;
	            	            "floating_offset" = 8;
	            	            "open_near_click_session" = true;
	            	            "open_near_click_wallpaper" = false;
	            	            "session_placement" = "floating";
	            	            "session_position" = "auto";
	            	            "shadow" = true;
	            	          };
	            	          "button_borders" = true;
	            	          "clipboard_enabled" = true;
	            	          "clipboard_keep_from_closed_apps" = true;
	            	          "setup_wizard_enabled" = true;
	            	          "show_close_buttons" = true;
	            	          "umbriel_overview_type_to_launch_enabled" = false;
	            	          "animation" = {
	            	            "enabled" = true;
	            	            "speed" = 1;
	            	          };
	            	          "mpris" = {
	            	            "blacklist" = [];
	            	          };
	            	          "clipboard_image_action_command" = "";
	            	          "disable_mipmaps" = false;
	            	          "input_borders" = true;
	            	          "settings_window_translucent" = true;
	            	        };
	            	      };
	            	    };
}
