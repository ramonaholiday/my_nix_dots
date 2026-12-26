{ pkgs, lib, ... }:
{
	programs.noctalia = {
	            	      enable = true;
	            	
	            	      settings = {
	            	        "accessibility" = {
	            	            "font_scale" = 1;
	            	            "high_contrast" = false;
	            	            "ui_scale" = 1;
	            	          };
	            	          "bluetooth" = {
	            	            "connect_when_enabled" = false;
	            	            "connection_notifications" = false;
	            	          };
	            	          "brightness" = {
	            	            "enable_scheduled_brightness" = false;
	            	            "ignore_mmids" = [];
	            	            "minimum_brightness" = 0;
	            	            "scheduled_day_brightness" = 1;
	            	            "scheduled_night_brightness" = 0.5;
	            	            "sync_all_monitors" = false;
	            	            "enable_ddcutil" = false;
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
	            	          "notification" = {
	            	            "border" = true;
	            	            "keep_dismissed_in_history" = true;
	            	            "max_visible" = 0;
	            	            "scale" = 1;
	            	            "width" = 360;
	            	            "colorize_icons" = false;
	            	            "layer" = "overlay";
	            	            "offset_x" = 20;
	            	            "offset_y" = 8;
	            	            "show_actions" = true;
	            	            "show_app_name" = true;
	            	            "show_progress_bar" = true;
	            	            "border_width" = 1;
	            	            "follow_focused_output" = false;
	            	            "group_by_app" = true;
	            	            "monitors" = [];
	            	            "newest_on_edge" = false;
	            	            "position" = "top_right";
	            	            "background_opacity" = 0.9700000286102295;
	            	            "border_color" = "outline_variant";
	            	            "collapse_on_dismiss" = true;
	            	            "enable_daemon" = true;
	            	            "history_retention_hours" = 0;
	            	          };
	            	          "plugin_settings" = {};
	            	          "plugins" = {
	            	            "auto_update" = "all";
	            	            "enabled" = [];
	            	            "source" = [
	            	              {
	            	                "name" = "official";
	            	                "enabled" = true;
	            	                "kind" = "git";
	            	                "location" = "https://github.com/noctalia-dev/official-plugins";
	            	              }
	            	              {
	            	                "location" = "https://github.com/noctalia-dev/community-plugins";
	            	                "name" = "community";
	            	                "enabled" = true;
	            	                "kind" = "git";
	            	              }
	            	            ];
	            	          };
	            	          "weather" = {
	            	            "enabled" = true;
	            	            "refresh_minutes" = 30;
	            	            "unit" = "metric";
	            	            "effects" = true;
	            	          };
	            	          "lockscreen" = {
	            	            "allow_empty_password" = false;
	            	            "blur_intensity" = 0.5;
	            	            "blurred_desktop" = false;
	            	            "tint_color" = "surface";
	            	            "transition" = [
	            	              "crt"
	            	            ];
	            	            "dnd" = false;
	            	            "lock_before_suspend" = true;
	            	            "monitors" = [];
	            	            "tint_intensity" = 0.30000001192092896;
	            	            "edge_smoothness" = 0.30000001192092896;
	            	            "enabled" = true;
	            	            "grace_period_seconds" = 0;
	            	            "transition_duration" = 600;
	            	            "wallpaper" = "";
	            	            "fingerprint" = true;
	            	          };
	            	          "nightlight" = {
	            	            "force" = false;
	            	            "temperature_day" = 6500;
	            	            "temperature_night" = 4000;
	            	            "enabled" = false;
	            	          };
	            	          "audio" = {
	            	            "enable_sounds" = true;
	            	            "enable_volume_sounds" = true;
	            	            "sound_volume" = 0.5;
	            	            "enable_notification_sounds" = true;
	            	            "enable_overdrive" = false;
	            	            "enable_power_sounds" = true;
	            	            "sound_theme" = "freedesktop";
	            	            "spectrum_frame_rate" = 60;
	            	            "application_volume_sinks" = [];
	            	            "colorize_icons" = false;
	            	            "enable_screenshot_sounds" = true;
	            	          };
	            	          "location" = {
	            	            "custom_schedule" = false;
	            	            "sunrise" = "";
	            	            "sunset" = "";
	            	            "address" = "";
	            	            "auto_locate" = false;
	            	          };
	            	          "lockscreen_widgets" = {
	            	            "enabled" = false;
	            	            "schema_version" = 2;
	            	            "widget_order" = [
	            	              "lockscreen-login-box@eDP-1"
	            	            ];
	            	            "grid" = {
	            	              "cell_size" = 16;
	            	              "major_interval" = 4;
	            	              "visible" = true;
	            	            };
	            	            "widget" = {
	            	              "lockscreen-login-box@eDP-1" = {
	            	                "rotation" = 0;
	            	                "type" = "login_box";
	            	                "settings" = {
	            	                  "center_password_text" = false;
	            	                  "show_keyboard_layout" = true;
	            	                  "background_radius" = 12;
	            	                  "input_radius" = 6;
	            	                  "show_media_controls" = true;
	            	                  "show_password_reveal" = true;
	            	                  "background_color" = "surface_container";
	            	                  "layout" = "regular";
	            	                  "show_login_button" = true;
	            	                  "show_media" = true;
	            	                  "show_session_buttons" = true;
	            	                  "show_unlock_hint" = true;
	            	                  "background_opacity" = 0.88;
	            	                  "input_opacity" = 1;
	            	                  "show_caps_lock" = true;
	            	                  "show_weather" = true;
	            	                };
	            	                "box_width" = 810;
	            	                "cx" = 960;
	            	                "enabled" = true;
	            	                "box_height" = 196;
	            	                "cy" = 898;
	            	                "output" = "eDP-1";
	            	                "placement_height" = 1080;
	            	                "placement_width" = 1920;
	            	              };
	            	            };
	            	          };
	            	          "osd" = {
	            	            "background_opacity" = 0.9700000286102295;
	            	            "border_width" = 1;
	            	            "offset_x" = 20;
	            	            "kinds" = {
	            	              "bluetooth" = true;
	            	              "caffeine" = true;
	            	              "custom" = true;
	            	              "media_volume" = true;
	            	              "wifi" = true;
	            	              "dnd" = true;
	            	              "lock_keys" = true;
	            	              "privacy" = true;
	            	              "volume_output" = true;
	            	              "media" = true;
	            	              "power_profile" = true;
	            	              "volume" = true;
	            	              "brightness" = true;
	            	              "keyboard_backlight" = true;
	            	              "keyboard_layout" = true;
	            	              "nightlight" = true;
	            	              "volume_input" = true;
	            	            };
	            	            "offset_y" = 8;
	            	            "position_vertical" = "top_center";
	            	            "border" = true;
	            	            "enabled" = true;
	            	            "follow_focused_output" = false;
	            	            "position" = "top_center";
	            	            "scale" = 1;
	            	            "border_color" = "outline_variant";
	            	            "hide_delay_ms" = 1400;
	            	            "monitors" = [];
	            	            "orientation" = "horizontal";
	            	          };
	            	          "theme" = {
	            	            "builtin" = "Catppuccin";
	            	            "community_palette" = "Catppuccin Mocha Mauve-Lavender";
	            	            "pure_black_dark" = false;
	            	            "shell_mode" = "follow";
	            	            "sync_color_scheme" = true;
	            	            "terminal_colors" = "palette";
	            	            "templates" = {
	            	              "enable_builtin_templates" = true;
	            	              "enable_community_templates" = true;
	            	              "builtin_ids" = [];
	            	              "community_ids" = [];
	            	            };
	            	            "custom_palette" = "";
	            	            "mode" = "dark";
	            	            "source" = "builtin";
	            	            "wallpaper_scheme" = "m3-content";
	            	          };
	            	          "control_center" = {
	            	            "show_shortcut_labels" = true;
	            	            "sidebar_section" = "full";
	            	            "calendar" = {
	            	              "hide_past_events" = false;
	            	              "past_events_threshold_minutes" = 30;
	            	              "show_events_card" = false;
	            	              "show_events_location" = false;
	            	              "show_week_numbers" = true;
	            	            };
	            	            "media" = {
	            	              "show_visualizer" = true;
	            	            };
	            	            "hidden_tabs" = [];
	            	            "show_avatar_border" = true;
	            	            "show_session_button" = true;
	            	            "sidebar" = "full";
	            	            "width" = 700;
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
	            	          "desktop_widgets" = {
	            	            "enabled" = false;
	            	            "schema_version" = 2;
	            	            "grid" = {
	            	              "major_interval" = 4;
	            	              "visible" = true;
	            	              "cell_size" = 16;
	            	            };
	            	          };
	            	          "hooks" = {
	            	            "colors_changed" = [];
	            	            "started" = [];
	            	            "battery_percentage_changed" = [];
	            	            "shutting_down" = [];
	            	            "wallpaper_changed" = [];
	            	            "wifi_enabled" = [];
	            	            "battery_charging" = [];
	            	            "battery_plugged" = [];
	            	            "logging_out" = [];
	            	            "rebooting" = [];
	            	            "session_unlocked" = [];
	            	            "theme_mode_changed" = [];
	            	            "bluetooth_enabled" = [];
	            	            "power_profile_changed" = [];
	            	            "session_locked" = [];
	            	            "wifi_disabled" = [];
	            	            "battery_discharging" = [];
	            	            "bluetooth_disabled" = [];
	            	          };
	            	          "storage" = {
	            	            "key_file" = "";
	            	            "key_source" = "secret-service";
	            	          };
	            	          "system" = {
	            	            "monitor" = {
	            	              "net_rx_critical_threshold" = 50;
	            	              "gpu_temp_critical_threshold" = 85;
	            	              "gpu_usage_activity_threshold" = 50;
	            	              "net_rx_activity_threshold" = 1;
	            	              "ram_pct_critical_threshold" = 90;
	            	              "swap_pct_critical_threshold" = 80;
	            	              "cpu_temp_activity_threshold" = 60;
	            	              "disk_free_activity_threshold" = 80;
	            	              "ram_pct_activity_threshold" = 60;
	            	              "enabled" = true;
	            	              "gpu_temp_activity_threshold" = 60;
	            	              "gpu_vram_activity_threshold" = 50;
	            	              "memory_poll_seconds" = 2;
	            	              "cpu_temp_critical_threshold" = 85;
	            	              "cpu_usage_critical_threshold" = 90;
	            	              "disk_free_critical_threshold" = 95;
	            	              "disk_used_pct_activity_threshold" = 80;
	            	              "gpu_usage_critical_threshold" = 95;
	            	              "disk_free_pct_activity_threshold" = 80;
	            	              "disk_used_pct_critical_threshold" = 95;
	            	              "gpu_poll_seconds" = 5;
	            	              "gpu_vram_critical_threshold" = 90;
	            	              "disk_poll_seconds" = 10;
	            	              "disk_used_activity_threshold" = 80;
	            	              "cpu_freq_activity_threshold" = 2.5;
	            	              "cpu_freq_critical_threshold" = 4.5;
	            	              "cpu_temp_sensor_path" = "";
	            	              "disk_used_critical_threshold" = 95;
	            	              "cpu_poll_seconds" = 2;
	            	              "cpu_usage_activity_threshold" = 50;
	            	              "net_tx_activity_threshold" = 1;
	            	              "net_tx_critical_threshold" = 50;
	            	              "network_poll_seconds" = 3;
	            	              "disk_free_pct_critical_threshold" = 95;
	            	              "swap_pct_activity_threshold" = 20;
	            	            };
	            	          };
	            	          "battery" = {
	            	            "warning_threshold" = 10;
	            	          };
	            	          "idle" = {
	            	            "behavior_order" = [
	            	              "lock"
	            	              "screen-off"
	            	              "lock-and-suspend"
	            	            ];
	            	            "pre_action_fade_seconds" = 2;
	            	            "behavior" = {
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
	            	              "lock" = {
	            	                "locked_timeout" = 0;
	            	                "resume_command" = "";
	            	                "timeout" = 600;
	            	                "action" = "lock";
	            	                "command" = "";
	            	                "enabled" = false;
	            	              };
	            	            };
	            	          };
	            	          "keybinds" = {
	            	            "right" = [
	            	              "Right"
	            	            ];
	            	            "select_all" = [
	            	              "Ctrl+a"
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
	            	            "cancel" = [
	            	              "Escape"
	            	            ];
	            	            "category_next" = [
	            	              "Ctrl+Tab"
	            	            ];
	            	            "copy" = [
	            	              "Ctrl+c"
	            	            ];
	            	            "down" = [
	            	              "Down"
	            	            ];
	            	            "save" = [
	            	              "Ctrl+s"
	            	            ];
	            	            "tab_previous" = [
	            	              "Shift+ISO_Left_Tab"
	            	            ];
	            	            "category_previous" = [
	            	              "Ctrl+Shift+ISO_Left_Tab"
	            	            ];
	            	            "delete" = [
	            	              "Delete"
	            	            ];
	            	            "left" = [
	            	              "Left"
	            	            ];
	            	          };
	            	          "shell" = {
	            	            "screenshot" = {
	            	              "remember_last_region" = false;
	            	              "show_cursor" = false;
	            	              "show_region_dimensions" = true;
	            	              "show_region_hint" = true;
	            	              "region_dim_opacity" = 0.6499999761581421;
	            	              "confirm_region" = false;
	            	              "copy_to_clipboard" = true;
	            	              "directory" = "";
	            	              "filename_pattern" = "";
	            	              "skip_annotate_on_copy_save" = false;
	            	              "append_mode_suffix" = true;
	            	              "quality" = 90;
	            	              "pipe_command" = "";
	            	              "pipe_to_command" = false;
	            	              "annotate" = false;
	            	              "delete_clears_clipboard" = true;
	            	              "format" = "png";
	            	              "freeze_screen" = true;
	            	              "region_modifier" = "none";
	            	              "save_to_file" = true;
	            	              "region_border_width" = 2;
	            	            };
	            	            "app_icon_source" = "desktop";
	            	            "clipboard_history_max_entries" = 100;
	            	            "clipboard_keep_from_closed_apps" = true;
	            	            "corner_radius_scale" = 1;
	            	            "external_ip_enabled" = false;
	            	            "niri_overview_close_on_launch_enabled" = false;
	            	            "telemetry_enabled" = false;
	            	            "umbriel_audio_provider_enabled" = false;
	            	            "clipboard_auto_paste" = "auto";
	            	            "clipboard_image_action_command" = "";
	            	            "disable_mipmaps" = false;
	            	            "popup_borders" = true;
	            	            "show_location" = true;
	            	            "umbriel_overview_type_to_launch_enabled" = false;
	            	            "shadow" = {
	            	              "alpha" = 0.550000011920929;
	            	              "direction" = "down";
	            	            };
	            	            "window_switcher" = {
	            	              "show_app_icon" = true;
	            	              "show_caption" = true;
	            	              "show_count" = true;
	            	              "style" = "compact";
	            	              "colorize_icons" = true;
	            	              "current_workspace_only" = false;
	            	              "mru" = true;
	            	              "show_all_outputs" = true;
	            	            };
	            	            "date_format" = "%x, %A";
	            	            "password_style" = "default";
	            	            "time_format" = "{:%H:%M}";
	            	            "umbriel_overview_close_on_launch_enabled" = false;
	            	            "keyboard_layout" = {};
	            	            "mpris" = {
	            	              "blacklist" = [];
	            	            };
	            	            "session" = {
	            	              "actions" = [
	            	                {
	            	                  "countdown_seconds" = 0;
	            	                  "enabled" = true;
	            	                  "action" = "lock";
	            	                  "command" = "";
	            	                  "glyph" = "";
	            	                  "label" = "";
	            	                  "lockscreen_shortcut" = "";
	            	                  "shortcut" = "1";
	            	                  "variant" = "default";
	            	                }
	            	                {
	            	                  "action" = "shutdown";
	            	                  "countdown_seconds" = 0;
	            	                  "enabled" = true;
	            	                  "label" = "";
	            	                  "lockscreen_shortcut" = "";
	            	                  "shortcut" = "5";
	            	                  "command" = "";
	            	                  "glyph" = "";
	            	                  "variant" = "destructive";
	            	                }
	            	                {
	            	                  "shortcut" = "2";
	            	                  "variant" = "default";
	            	                  "countdown_seconds" = 0;
	            	                  "glyph" = "";
	            	                  "label" = "";
	            	                  "action" = "logout";
	            	                  "command" = "";
	            	                  "enabled" = true;
	            	                  "lockscreen_shortcut" = "";
	            	                }
	            	                {
	            	                  "action" = "reboot";
	            	                  "countdown_seconds" = 0;
	            	                  "enabled" = true;
	            	                  "glyph" = "";
	            	                  "label" = "";
	            	                  "lockscreen_shortcut" = "";
	            	                  "shortcut" = "4";
	            	                  "command" = "";
	            	                  "variant" = "default";
	            	                }
	            	              ];
	            	              "grid" = true;
	            	              "grid_columns" = 2;
	            	              "show_shortcuts" = false;
	            	              "power" = {};
	            	            };
	            	            "button_borders" = true;
	            	            "circular_avatar" = true;
	            	            "font_family" = "Iosevka NFM";
	            	            "polkit_agent" = false;
	            	            "polkit_colorize_icons" = false;
	            	            "readline_shortcuts" = false;
	            	            "settings_window_translucent" = true;
	            	            "show_close_buttons" = true;
	            	            "launch_apps_as_systemd_services" = false;
	            	            "niri_overview_type_to_launch_enabled" = false;
	            	            "offline_mode" = false;
	            	            "setup_wizard_enabled" = true;
	            	            "greeter_sync" = {
	            	              "auto_sync" = false;
	            	            };
	            	            "launcher" = {
	            	              "dmenu" = {};
	            	              "app_grid" = true;
	            	              "categories" = true;
	            	              "category_icons_only" = true;
	            	              "provider_prefix" = "/";
	            	              "panels" = {
	            	                "ignored" = [
	            	                  "polkit"
	            	                  "setup-wizard"
	            	                  "test"
	            	                  "launcher"
	            	                ];
	            	              };
	            	              "auto_paste" = "auto";
	            	              "colorize_icons" = false;
	            	              "compact" = false;
	            	              "show_app_origin_indicator" = true;
	            	              "track_usage" = false;
	            	              "fetch_exchange_rates" = true;
	            	              "search_position" = "top";
	            	              "show_app_actions" = false;
	            	              "show_icons" = true;
	            	              "show_settings_button" = true;
	            	              "width" = 560;
	            	              "default_view" = "all";
	            	              "ignore_mouse" = false;
	            	              "layout" = "full";
	            	              "pinned" = [];
	            	              "show_navigation_labels" = true;
	            	              "show_session_button" = true;
	            	              "sort_by_usage" = false;
	            	            };
	            	            "clipboard_confirm_clear_history" = true;
	            	            "screen_time_enabled" = false;
	            	            "settings_expand_all_groups" = false;
	            	            "shared_gl_context" = true;
	            	            "animation" = {
	            	              "enabled" = true;
	            	              "speed" = 1;
	            	            };
	            	            "avatar_path" = "";
	            	            "card_borders" = true;
	            	            "input_borders" = true;
	            	            "launch_apps_custom_command" = "";
	            	            "screen_time_colorize_icons" = false;
	            	            "settings_show_advanced" = true;
	            	            "panel" = {
	            	              "border_width" = 0;
	            	              "borders" = true;
	            	              "clipboard_position" = "center";
	            	              "control_center_placement" = "floating";
	            	              "floating_offset" = 8;
	            	              "control_center_position" = "auto";
	            	              "launcher_placement" = "floating";
	            	              "open_near_click_launcher" = false;
	            	              "open_near_click_session" = true;
	            	              "polkit_position" = "center";
	            	              "session_position" = "auto";
	            	              "shadow" = true;
	            	              "wallpaper_placement" = "attached";
	            	              "border_color" = "outline_variant";
	            	              "clipboard_placement" = "floating";
	            	              "floating_layer" = "overlay";
	            	              "open_near_click_wallpaper" = false;
	            	              "transparency_mode" = "soft";
	            	              "wallpaper_position" = "auto";
	            	              "list_item_background" = false;
	            	              "polkit_placement" = "floating";
	            	              "session_placement" = "floating";
	            	              "wallpaper_show_names" = true;
	            	              "launcher_position" = "auto";
	            	              "open_near_click_clipboard" = false;
	            	              "open_near_click_control_center" = false;
	            	            };
	            	            "screen_corners" = {
	            	              "enabled" = false;
	            	              "size" = 1;
	            	            };
	            	            "clipboard_enabled" = true;
	            	            "popup_shadows" = true;
	            	            "privacy" = {
	            	              "cam_filter_regex" = "";
	            	              "mic_filter_regex" = "";
	            	              "screen_filter_regex" = "";
	            	            };
	            	          };
	            	          "widget" = {
	            	            "session" = {
	            	              "color" = "on_primary";
	            	              "icon_color" = "on_primary";
	            	              "type" = "session";
	            	              "capsule_border" = "on_primary";
	            	              "capsule_fill" = "on_error_container";
	            	            };
	            	            "workspaces" = {
	            	              "capsule_padding" = 0;
	            	              "empty_color" = "primary";
	            	              "focused_color" = "secondary";
	            	              "occupied_color" = "primary";
	            	              "style" = "focus_hint";
	            	              "type" = "workspaces";
	            	              "capsule_border_width" = 2;
	            	              "capsule_radius" = "auto";
	            	              "show_glyph" = false;
	            	            };
	            	            "keyboard_layout" = {
	            	              "hide_when_single_layout" = false;
	            	              "type" = "keyboard_layout";
	            	            };
	            	            "media" = {
	            	              "art_size" = 16;
	            	              "circular_album_art" = true;
	            	              "max_length" = 800;
	            	              "min_length" = 0;
	            	              "rotate_album_art" = true;
	            	              "title_scroll" = "none";
	            	              "type" = "media";
	            	            };
	            	            "output_volume" = {
	            	              "device" = "output";
	            	              "type" = "volume";
	            	            };
	            	            "spacer" = {
	            	              "interactive" = false;
	            	              "type" = "spacer";
	            	            };
	            	            "temp" = {
	            	              "stat" = "cpu_temp";
	            	              "type" = "sysmon";
	            	            };
	            	            "clock" = {
	            	              "format" = "{:%b %d, %H:%M}";
	            	              "type" = "clock";
	            	              "vertical_format" = "{:%H%n%M}";
	            	              "capsule_radius" = "auto";
	            	            };
	            	            "cpu" = {
	            	              "stat" = "cpu_usage";
	            	              "type" = "sysmon";
	            	            };
	            	            "input_volume" = {
	            	              "device" = "input";
	            	              "type" = "volume";
	            	            };
	            	            "launcher" = {
	            	              "glyph" = "grid-dots";
	            	              "type" = "launcher";
	            	            };
	            	            "network_rx" = {
	            	              "stat" = "net_rx";
	            	              "type" = "sysmon";
	            	            };
	            	            "network_tx" = {
	            	              "type" = "sysmon";
	            	              "stat" = "net_tx";
	            	            };
	            	            "active_window" = {
	            	              "type" = "active_window";
	            	              "display" = "text_only";
	            	              "empty_label" = "Noctalia Shell";
	            	              "icon_size" = 16;
	            	              "max_length" = 800;
	            	              "min_length" = 0;
	            	              "show_empty_label" = true;
	            	              "title_scroll" = "none";
	            	            };
	            	            "date" = {
	            	              "format" = "{:%a %d %b}";
	            	              "type" = "clock";
	            	            };
	            	            "ram" = {
	            	              "stat" = "ram_used";
	            	              "type" = "sysmon";
	            	            };
	            	            "lock_keys" = {
	            	              "type" = "lock_keys";
	            	              "display" = "short";
	            	              "hide_when_off" = false;
	            	              "show_caps_lock" = true;
	            	              "show_num_lock" = true;
	            	              "show_scroll_lock" = false;
	            	            };
	            	            "network" = {
	            	              "show_label" = false;
	            	              "type" = "network";
	            	            };
	            	          };
	            	          "backdrop" = {
	            	            "tint_intensity" = 0.30000001192092896;
	            	            "blur_intensity" = 0.5;
	            	            "enabled" = false;
	            	          };
	            	          "bar" = {
	            	            "order" = [
	            	              "default"
	            	            ];
	            	            "default" = {
	            	              "shadow" = false;
	            	              "show_tooltip" = true;
	            	              "thickness" = 30;
	            	              "auto_hide_reserve_space" = true;
	            	              "enabled" = true;
	            	              "font_weight" = 500;
	            	              "radius_bottom_left" = 10;
	            	              "reserve_space" = true;
	            	              "dead_zone" = {
	            	                "click_through" = false;
	            	              };
	            	              "auto_hide" = false;
	            	              "capsule_radius" = 8;
	            	              "color" = "primary";
	            	              "compositor_blur" = true;
	            	              "margin_ends" = 0;
	            	              "padding" = 7;
	            	              "radius" = 10;
	            	              "capsule_thickness" = 0.6700000166893005;
	            	              "contact_shadow" = false;
	            	              "font_scale" = 1;
	            	              "position" = "top";
	            	              "radius_top_right" = 0;
	            	              "widget_spacing" = 5;
	            	              "capsule_opacity" = 1;
	            	              "center" = [
	            	                "clock"
	            	              ];
	            	              "concave_edge_corners" = true;
	            	              "font_family" = "Iosevka NFM";
	            	              "start" = [
	            	                "group:g3"
	            	                "group:g1"
	            	              ];
	            	              "auto_hide_delay_ms" = 0;
	            	              "capsule_border_width" = 1;
	            	              "hover_highlight" = true;
	            	              "scale" = 1;
	            	              "show_on_workspace_switch" = true;
	            	              "border_width" = 1;
	            	              "capsule" = true;
	            	              "end" = [
	            	                "tray"
	            	                "group:g2"
	            	                "session"
	            	              ];
	            	              "panel_overlap" = 0;
	            	              "radius_top_left" = 0;
	            	              "smart_auto_hide" = false;
	            	              "border" = "primary";
	            	              "capsule_border" = "on_primary_container";
	            	              "layer" = "top";
	            	              "radius_bottom_right" = 10;
	            	              "capsule_group" = [
	            	                {
	            	                  "border" = "primary";
	            	                  "enabled" = true;
	            	                  "members" = [
	            	                    "color_picker"
	            	                    "screenshot"
	            	                    "keyboard_layout"
	            	                    "notifications"
	            	                    "clipboard"
	            	                    "network"
	            	                    "bluetooth"
	            	                    "volume"
	            	                    "battery"
	            	                  ];
	            	                  "opacity" = 1;
	            	                  "padding" = 6;
	            	                  "radius" = 8;
	            	                  "accordion" = false;
	            	                  "border_width" = 1;
	            	                  "fill" = "surface_container";
	            	                  "id" = "g2";
	            	                  "widget_spacing" = 5;
	            	                  "accordion_direction" = "end";
	            	                }
	            	                {
	            	                  "accordion" = false;
	            	                  "border" = "primary";
	            	                  "enabled" = true;
	            	                  "fill" = "surface_container";
	            	                  "padding" = 3;
	            	                  "accordion_direction" = "end";
	            	                  "border_width" = 1;
	            	                  "id" = "g1";
	            	                  "members" = [
	            	                    "workspaces"
	            	                    "active_window"
	            	                  ];
	            	                  "opacity" = 1;
	            	                }
	            	                {
	            	                  "opacity" = 1;
	            	                  "padding" = 3;
	            	                  "radius" = 8;
	            	                  "accordion" = false;
	            	                  "fill" = "surface_container";
	            	                  "id" = "g3";
	            	                  "members" = [
	            	                    "launcher"
	            	                  ];
	            	                  "accordion_direction" = "end";
	            	                  "border" = "on_primary_container";
	            	                  "border_width" = 1;
	            	                  "enabled" = true;
	            	                }
	            	              ];
	            	              "background_opacity" = 0.7999999523162842;
	            	              "capsule_fill" = "surface_container";
	            	              "capsule_padding" = 3;
	            	              "margin_edge" = 0;
	            	              "margin_opposite_edge" = 0;
	            	            };
	            	          };
	            	          "calendar" = {
	            	            "event_date_format" = "%A %e %B";
	            	            "event_time_format" = "%H:%M";
	            	            "refresh_minutes" = 15;
	            	            "reminders" = {
	            	              "default_lead_minutes" = 10;
	            	              "enabled" = true;
	            	              "use_event_reminders" = true;
	            	              "all_day_digest_time" = "09:00";
	            	            };
	            	            "dedupe_events" = false;
	            	            "dedupe_ignore_patterns" = [];
	            	            "enabled" = false;
	            	          };
	            	          "dock" = {
	            	            "radius_bottom_right" = 16;
	            	            "smart_auto_hide" = false;
	            	            "active_monitor_only" = false;
	            	            "border_width" = 0;
	            	            "inactive_scale" = 0.8500000238418579;
	            	            "show_running" = true;
	            	            "auto_hide_reveal_delay_ms" = 250;
	            	            "background_opacity" = 0.8799999952316284;
	            	            "enabled" = false;
	            	            "position" = "bottom";
	            	            "radius_top_right" = 16;
	            	            "show_dots" = false;
	            	            "layer" = "top";
	            	            "magnification" = true;
	            	            "magnification_scale" = 1.4500000476837158;
	            	            "auto_hide" = false;
	            	            "radius" = 16;
	            	            "icon_saturation" = 1;
	            	            "inactive_opacity" = 0.8500000238418579;
	            	            "item_spacing" = 6;
	            	            "launcher_custom_image" = "";
	            	            "main_axis_padding" = 16;
	            	            "margin_edge" = 0;
	            	            "icon_shadow" = false;
	            	            "reserve_space" = true;
	            	            "border" = "outline_variant";
	            	            "compositor_blur" = false;
	            	            "radius_top_left" = 16;
	            	            "shadow" = true;
	            	            "show_instance_count" = true;
	            	            "active_opacity" = 1;
	            	            "active_scale" = 1;
	            	            "colorize_icons" = false;
	            	            "cross_axis_padding" = 8;
	            	            "icon_size" = 48;
	            	            "launcher_icon" = "grid-dots";
	            	            "launcher_position" = "none";
	            	            "pinned" = [
	            	            ];
	            	            "concave_edge_corners" = false;
	            	            "launcher_custom_image_colorize" = false;
	            	            "margin_ends" = 0;
	            	            "radius_bottom_left" = 16;
	            	          };
	            	          "wallpaper" = {
	            	            "sync_transitions" = true;
	            	            "transition_duration" = 1500;
	            	            "transition_on_startup" = false;
	            	            "directory_dark" = "";
	            	            "directory_light" = "";
	            	            "edge_smoothness" = 0.30000001192092896;
	            	            "per_monitor_directories" = false;
	            	            "transition" = [
	            	              "crt"
	            	            ];
	            	            "automation" = {
	            	              "pause_on_fullscreen" = false;
	            	              "recursive" = false;
	            	              "enabled" = false;
	            	              "interval_seconds" = 1800;
	            	              "order" = "random";
	            	            };
	            	            "directory" = "";
	            	            "enabled" = true;
	            	            "fill_color" = "";
	            	            "fill_mode" = "crop";
	            	          };
	            	      };
	            	    };
}
