{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    catppuccin.url = "github:catppuccin/nix";
    
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    fjordlauncher = {
          url = "github:hero-persson/FjordLauncherUnlocked";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
  };

  outputs = {
    self,
    catppuccin,
    fjordlauncher,
    home-manager,
    nixpkgs,
    noctalia,
    ...
  } @ inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs outputs; };
        modules = [
          ./nixos/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useUserPackages = true;
            home-manager.users.asusx515ea.home.stateVersion = "26.05";
            home-manager.users.asusx515ea.imports = [
              ./home-manager/home.nix
              ./home-manager/themes.nix
              inputs.noctalia.homeModules.default
              inputs.catppuccin.homeModules.default
            ];
            home-manager.users.asusx515ea = {
            	    programs.noctalia = {
            	      enable = true;
            	
            	      settings = {
						"dock" = {
						    "active_opacity" = 1;
						    "border_width" = 0;
						    "colorize_icons" = false;
						    "icon_size" = 48;
						    "margin_edge" = 0;
						    "margin_ends" = 0;
						    "show_dots" = false;
						    "smart_auto_hide" = false;
						    "main_axis_padding" = 16;
						    "border" = "outline_variant";
						    "concave_edge_corners" = false;
						    "item_spacing" = 6;
						    "radius" = 16;
						    "radius_bottom_left" = 16;
						    "shadow" = true;
						    "icon_saturation" = 1;
						    "icon_shadow" = false;
						    "inactive_opacity" = 0.8500000238418579;
						    "radius_top_right" = 16;
						    "show_instance_count" = true;
						    "show_running" = true;
						    "auto_hide_reveal_delay_ms" = 250;
						    "launcher_custom_image" = "";
						    "magnification_scale" = 1.4500000476837158;
						    "radius_bottom_right" = 16;
						    "radius_top_left" = 16;
						    "reserve_space" = true;
						    "magnification" = true;
						    "enabled" = false;
						    "active_scale" = 1;
						    "cross_axis_padding" = 8;
						    "layer" = "top";
						    "pinned" = [
						      "kitty"
						      "librewolf"
						    ];
						    "position" = "bottom";
						    "active_monitor_only" = false;
						    "auto_hide" = false;
						    "background_opacity" = 0.8799999952316284;
						    "compositor_blur" = false;
						    "inactive_scale" = 0.8500000238418579;
						    "launcher_custom_image_colorize" = false;
						    "launcher_icon" = "grid-dots";
						    "launcher_position" = "none";
						  };
						  "bar" = {
						    "order" = [
						      "default"
						    ];
						    "default" = {
						      "color" = "primary";
						      "concave_edge_corners" = true;
						      "radius_top_left" = 0;
						      "capsule_group" = [
						        {
						          "border" = "primary";
						          "border_width" = 1;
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
						          "radius" = 8;
						          "widget_spacing" = 5;
						          "accordion" = false;
						          "enabled" = true;
						          "fill" = "surface_container";
						          "id" = "g2";
						          "opacity" = 1;
						          "padding" = 6;
						          "accordion_direction" = "end";
						        }
						        {
						          "accordion" = false;
						          "accordion_direction" = "end";
						          "border_width" = 1;
						          "enabled" = true;
						          "id" = "g1";
						          "members" = [
						            "workspaces"
						            "active_window"
						          ];
						          "border" = "primary";
						          "fill" = "surface_container";
						          "opacity" = 1;
						          "padding" = 3;
						        }
						        {
						          "radius" = 8;
						          "border_width" = 1;
						          "enabled" = true;
						          "fill" = "surface_container";
						          "id" = "g3";
						          "members" = [
						            "launcher"
						          ];
						          "padding" = 3;
						          "accordion" = false;
						          "accordion_direction" = "end";
						          "border" = "on_primary_container";
						          "opacity" = 1;
						        }
						      ];
						      "center" = [
						        "clock"
						      ];
						      "layer" = "top";
						      "margin_edge" = 0;
						      "show_on_workspace_switch" = true;
						      "start" = [
						        "group:g3"
						        "group:g1"
						      ];
						      "widget_spacing" = 5;
						      "font_family" = "Iosevka NFM";
						      "capsule_thickness" = 0.6700000166893005;
						      "background_opacity" = 0.7999999523162842;
						      "capsule_fill" = "surface_container";
						      "padding" = 7;
						      "auto_hide" = false;
						      "capsule_border" = "on_primary_container";
						      "capsule_border_width" = 1;
						      "capsule_radius" = 8;
						      "contact_shadow" = false;
						      "radius" = 10;
						      "reserve_space" = true;
						      "scale" = 1;
						      "auto_hide_reserve_space" = true;
						      "border_width" = 1;
						      "font_scale" = 1;
						      "smart_auto_hide" = false;
						      "thickness" = 30;
						      "dead_zone" = {
						        "click_through" = false;
						      };
						      "enabled" = true;
						      "hover_highlight" = true;
						      "panel_overlap" = 0;
						      "position" = "top";
						      "radius_bottom_left" = 10;
						      "radius_bottom_right" = 10;
						      "radius_top_right" = 0;
						      "shadow" = false;
						      "compositor_blur" = true;
						      "font_weight" = 500;
						      "capsule_padding" = 3;
						      "auto_hide_delay_ms" = 0;
						      "border" = "primary";
						      "capsule" = true;
						      "capsule_opacity" = 1;
						      "show_tooltip" = true;
						      "end" = [
						        "tray"
						        "group:g2"
						        "session"
						      ];
						      "margin_ends" = 0;
						      "margin_opposite_edge" = 0;
						    };
						  };
						  "calendar" = {
						    "event_date_format" = "%A %e %B";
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
						  };
						  "lockscreen" = {
						    "monitors" = [];
						    "blur_intensity" = 0.5;
						    "enabled" = true;
						    "fingerprint" = true;
						    "grace_period_seconds" = 0;
						    "lock_before_suspend" = true;
						    "transition_duration" = 600;
						    "wallpaper" = "";
						    "dnd" = false;
						    "edge_smoothness" = 0.30000001192092896;
						    "allow_empty_password" = false;
						    "tint_color" = "surface";
						    "tint_intensity" = 0.30000001192092896;
						    "transition" = [
						      "crt"
						    ];
						    "blurred_desktop" = false;
						  };
						  "widget" = {
						    "launcher" = {
						      "type" = "launcher";
						      "glyph" = "grid-dots";
						    };
						    "network_rx" = {
						      "type" = "sysmon";
						      "stat" = "net_rx";
						    };
						    "temp" = {
						      "stat" = "cpu_temp";
						      "type" = "sysmon";
						    };
						    "active_window" = {
						      "empty_label" = "Noctalia Shell";
						      "icon_size" = 16;
						      "max_length" = 800;
						      "min_length" = 0;
						      "show_empty_label" = true;
						      "title_scroll" = "none";
						      "type" = "active_window";
						      "display" = "text_only";
						    };
						    "spacer" = {
						      "interactive" = false;
						      "type" = "spacer";
						    };
						    "workspaces" = {
						      "capsule_padding" = 0;
						      "empty_color" = "primary";
						      "focused_color" = "secondary";
						      "occupied_color" = "primary";
						      "show_glyph" = false;
						      "style" = "focus_hint";
						      "type" = "workspaces";
						      "capsule_border_width" = 2;
						    };
						    "clock" = {
						      "capsule_radius" = "auto";
						      "format" = "{:%b %d, %H:%M}";
						      "type" = "clock";
						      "vertical_format" = "{:%H%n%M}";
						    };
						    "date" = {
						      "format" = "{:%a %d %b}";
						      "type" = "clock";
						    };
						    "input_volume" = {
						      "device" = "input";
						      "type" = "volume";
						    };
						    "keyboard_layout" = {
						      "hide_when_single_layout" = false;
						      "type" = "keyboard_layout";
						    };
						    "lock_keys" = {
						      "show_scroll_lock" = false;
						      "type" = "lock_keys";
						      "display" = "short";
						      "hide_when_off" = false;
						      "show_caps_lock" = true;
						      "show_num_lock" = true;
						    };
						    "media" = {
						      "max_length" = 800;
						      "min_length" = 0;
						      "rotate_album_art" = true;
						      "title_scroll" = "none";
						      "type" = "media";
						      "art_size" = 16;
						      "circular_album_art" = true;
						    };
						    "ram" = {
						      "stat" = "ram_used";
						      "type" = "sysmon";
						    };
						    "session" = {
						      "capsule_border" = "on_primary";
						      "capsule_fill" = "on_error_container";
						      "color" = "on_primary";
						      "icon_color" = "on_primary";
						      "type" = "session";
						    };
						    "cpu" = {
						      "stat" = "cpu_usage";
						      "type" = "sysmon";
						    };
						    "network" = {
						      "show_label" = false;
						      "type" = "network";
						    };
						    "network_tx" = {
						      "stat" = "net_tx";
						      "type" = "sysmon";
						    };
						    "output_volume" = {
						      "type" = "volume";
						      "device" = "output";
						    };
						  };
						  "backdrop" = {
						    "tint_intensity" = 0.30000001192092896;
						    "blur_intensity" = 0.5;
						    "enabled" = false;
						  };
						  "battery" = {
						    "warning_threshold" = 10;
						  };
						  "control_center" = {
						    "sidebar" = "full";
						    "sidebar_section" = "full";
						    "width" = 700;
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
						    "show_session_button" = true;
						    "calendar" = {
						      "hide_past_events" = false;
						      "past_events_threshold_minutes" = 30;
						      "show_events_card" = false;
						      "show_events_location" = false;
						      "show_week_numbers" = true;
						    };
						    "hidden_tabs" = [];
						    "show_avatar_border" = true;
						    "show_shortcut_labels" = true;
						  };
						  "desktop_widgets" = {
						    "grid" = {
						      "cell_size" = 16;
						      "major_interval" = 4;
						      "visible" = true;
						    };
						    "enabled" = false;
						    "schema_version" = 2;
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
						        "box_height" = 196;
						        "cx" = 960;
						        "enabled" = true;
						        "output" = "eDP-1";
						        "placement_height" = 1080;
						        "placement_width" = 1920;
						        "rotation" = 0;
						        "box_width" = 810;
						        "cy" = 898;
						        "type" = "login_box";
						        "settings" = {
						          "background_opacity" = 0.88;
						          "input_radius" = 6;
						          "layout" = "regular";
						          "show_keyboard_layout" = true;
						          "show_login_button" = true;
						          "show_media_controls" = true;
						          "show_password_reveal" = true;
						          "show_session_buttons" = true;
						          "center_password_text" = false;
						          "show_media" = true;
						          "background_radius" = 12;
						          "show_caps_lock" = true;
						          "show_unlock_hint" = true;
						          "show_weather" = true;
						          "background_color" = "surface_container";
						          "input_opacity" = 1;
						        };
						      };
						    };
						  };
						  "system" = {
						    "monitor" = {
						      "net_rx_activity_threshold" = 1;
						      "net_rx_critical_threshold" = 50;
						      "cpu_freq_activity_threshold" = 2.5;
						      "cpu_temp_activity_threshold" = 60;
						      "cpu_usage_activity_threshold" = 50;
						      "disk_used_pct_critical_threshold" = 95;
						      "memory_poll_seconds" = 2;
						      "swap_pct_critical_threshold" = 80;
						      "disk_free_activity_threshold" = 80;
						      "disk_free_pct_critical_threshold" = 95;
						      "gpu_usage_critical_threshold" = 95;
						      "gpu_vram_activity_threshold" = 50;
						      "net_tx_activity_threshold" = 1;
						      "swap_pct_activity_threshold" = 20;
						      "cpu_temp_sensor_path" = "";
						      "disk_poll_seconds" = 10;
						      "disk_used_activity_threshold" = 80;
						      "disk_used_pct_activity_threshold" = 80;
						      "network_poll_seconds" = 3;
						      "cpu_usage_critical_threshold" = 90;
						      "disk_free_critical_threshold" = 95;
						      "gpu_poll_seconds" = 5;
						      "net_tx_critical_threshold" = 50;
						      "cpu_freq_critical_threshold" = 4.5;
						      "cpu_temp_critical_threshold" = 85;
						      "enabled" = true;
						      "gpu_usage_activity_threshold" = 50;
						      "cpu_poll_seconds" = 2;
						      "disk_free_pct_activity_threshold" = 80;
						      "disk_used_critical_threshold" = 95;
						      "gpu_temp_activity_threshold" = 60;
						      "ram_pct_activity_threshold" = 60;
						      "ram_pct_critical_threshold" = 90;
						      "gpu_temp_critical_threshold" = 85;
						      "gpu_vram_critical_threshold" = 90;
						    };
						  };
						  "weather" = {
						    "effects" = true;
						    "enabled" = true;
						    "refresh_minutes" = 30;
						    "unit" = "metric";
						  };
						  "theme" = {
						    "custom_palette" = "";
						    "source" = "builtin";
						    "sync_color_scheme" = true;
						    "terminal_colors" = "palette";
						    "wallpaper_scheme" = "m3-content";
						    "templates" = {
						      "community_ids" = [];
						      "enable_builtin_templates" = true;
						      "enable_community_templates" = true;
						      "builtin_ids" = [];
						    };
						    "builtin" = "Catppuccin";
						    "community_palette" = "Catppuccin Mocha Mauve-Lavender";
						    "mode" = "dark";
						    "pure_black_dark" = false;
						    "shell_mode" = "follow";
						  };
						  "accessibility" = {
						    "ui_scale" = 1;
						    "font_scale" = 1;
						    "high_contrast" = false;
						  };
						  "bluetooth" = {
						    "connect_when_enabled" = false;
						    "connection_notifications" = false;
						  };
						  "location" = {
						    "sunset" = "";
						    "address" = "";
						    "auto_locate" = false;
						    "custom_schedule" = false;
						    "sunrise" = "";
						  };
						  "storage" = {
						    "key_source" = "secret-service";
						    "key_file" = "";
						  };
						  "brightness" = {
						    "scheduled_day_brightness" = 1;
						    "scheduled_night_brightness" = 0.5;
						    "sync_all_monitors" = false;
						    "enable_ddcutil" = false;
						    "enable_scheduled_brightness" = false;
						    "ignore_mmids" = [];
						    "minimum_brightness" = 0;
						  };
						  "hot_corners" = {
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
						    "top_left" = {
						      "command" = "";
						      "action" = "launcher";
						    };
						  };
						  "nightlight" = {
						    "enabled" = false;
						    "force" = false;
						    "temperature_day" = 6500;
						    "temperature_night" = 4000;
						  };
						  "osd" = {
						    "monitors" = [];
						    "position" = "top_center";
						    "scale" = 1;
						    "kinds" = {
						      "bluetooth" = true;
						      "custom" = true;
						      "power_profile" = true;
						      "keyboard_layout" = true;
						      "nightlight" = true;
						      "volume" = true;
						      "lock_keys" = true;
						      "media" = true;
						      "privacy" = true;
						      "brightness" = true;
						      "caffeine" = true;
						      "dnd" = true;
						      "keyboard_backlight" = true;
						      "media_volume" = true;
						      "volume_input" = true;
						      "volume_output" = true;
						      "wifi" = true;
						    };
						    "offset_y" = 8;
						    "orientation" = "horizontal";
						    "background_opacity" = 0.9700000286102295;
						    "border_width" = 1;
						    "enabled" = true;
						    "offset_x" = 20;
						    "position_vertical" = "top_center";
						    "border" = true;
						    "border_color" = "outline_variant";
						    "follow_focused_output" = false;
						    "hide_delay_ms" = 1400;
						  };
						  "wallpaper" = {
						    "directory_dark" = "";
						    "directory_light" = "";
						    "enabled" = true;
						    "fill_color" = "";
						    "sync_transitions" = true;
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
						    "edge_smoothness" = 0.30000001192092896;
						    "fill_mode" = "crop";
						    "per_monitor_directories" = false;
						    "transition_on_startup" = false;
						    "automation" = {
						      "order" = "random";
						      "pause_on_fullscreen" = false;
						      "recursive" = false;
						      "enabled" = false;
						      "interval_seconds" = 1800;
						    };
						    "directory" = "";
						  };
						  "hooks" = {
						    "battery_plugged" = [];
						    "bluetooth_enabled" = [];
						    "session_locked" = [];
						    "bluetooth_disabled" = [];
						    "logging_out" = [];
						    "rebooting" = [];
						    "theme_mode_changed" = [];
						    "battery_charging" = [];
						    "battery_percentage_changed" = [];
						    "colors_changed" = [];
						    "power_profile_changed" = [];
						    "started" = [];
						    "wifi_disabled" = [];
						    "wifi_enabled" = [];
						    "battery_discharging" = [];
						    "session_unlocked" = [];
						    "shutting_down" = [];
						    "wallpaper_changed" = [];
						  };
						  "plugin_settings" = {};
						  "idle" = {
						    "behavior_order" = [
						      "lock"
						      "screen-off"
						      "lock-and-suspend"
						    ];
						    "pre_action_fade_seconds" = 2;
						    "behavior" = {
						      "lock-and-suspend" = {
						        "timeout" = 900;
						        "action" = "lock_and_suspend";
						        "command" = "";
						        "enabled" = false;
						        "locked_timeout" = 0;
						        "resume_command" = "";
						      };
						      "screen-off" = {
						        "action" = "screen_off";
						        "command" = "";
						        "enabled" = false;
						        "locked_timeout" = 0;
						        "resume_command" = "";
						        "timeout" = 660;
						      };
						      "lock" = {
						        "enabled" = false;
						        "locked_timeout" = 0;
						        "resume_command" = "";
						        "timeout" = 600;
						        "action" = "lock";
						        "command" = "";
						      };
						    };
						  };
						  "keybinds" = {
						    "right" = [
						      "Right"
						    ];
						    "save" = [
						      "Ctrl+s"
						    ];
						    "select_all" = [
						      "Ctrl+a"
						    ];
						    "category_next" = [
						      "Ctrl+Tab"
						    ];
						    "down" = [
						      "Down"
						    ];
						    "tab_next" = [
						      "Tab"
						    ];
						    "tab_previous" = [
						      "Shift+ISO_Left_Tab"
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
						  };
						  "notification" = {
						    "colorize_icons" = false;
						    "newest_on_edge" = false;
						    "scale" = 1;
						    "show_actions" = true;
						    "show_progress_bar" = true;
						    "border_color" = "outline_variant";
						    "enable_daemon" = true;
						    "layer" = "overlay";
						    "max_visible" = 0;
						    "monitors" = [];
						    "offset_y" = 8;
						    "border" = true;
						    "collapse_on_dismiss" = true;
						    "follow_focused_output" = false;
						    "group_by_app" = true;
						    "background_opacity" = 0.9700000286102295;
						    "history_retention_hours" = 0;
						    "keep_dismissed_in_history" = true;
						    "offset_x" = 20;
						    "position" = "top_right";
						    "show_app_name" = true;
						    "width" = 360;
						    "border_width" = 1;
						  };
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
						        "enabled" = true;
						        "kind" = "git";
						        "location" = "https://github.com/noctalia-dev/community-plugins";
						        "name" = "community";
						      }
						    ];
						  };
						  "shell" = {
						    "clipboard_auto_paste" = "auto";
						    "clipboard_confirm_clear_history" = true;
						    "date_format" = "%x, %A";
						    "show_location" = true;
						    "umbriel_overview_close_on_launch_enabled" = false;
						    "avatar_path" = "";
						    "circular_avatar" = true;
						    "clipboard_image_action_command" = "";
						    "clipboard_keep_from_closed_apps" = true;
						    "corner_radius_scale" = 1;
						    "disable_mipmaps" = false;
						    "screen_time_colorize_icons" = false;
						    "settings_window_translucent" = true;
						    "launch_apps_as_systemd_services" = false;
						    "niri_overview_close_on_launch_enabled" = false;
						    "niri_overview_type_to_launch_enabled" = false;
						    "time_format" = "{:%H:%M}";
						    "keyboard_layout" = {};
						    "screen_corners" = {
						      "size" = 1;
						      "enabled" = false;
						    };
						    "session" = {
						      "show_shortcuts" = false;
						      "power" = {};
						      "actions" = [
						        {
						          "action" = "lock";
						          "command" = "";
						          "countdown_seconds" = 0;
						          "enabled" = true;
						          "glyph" = "";
						          "lockscreen_shortcut" = "";
						          "variant" = "default";
						          "label" = "";
						          "shortcut" = "1";
						        }
						        {
						          "glyph" = "";
						          "lockscreen_shortcut" = "";
						          "shortcut" = "5";
						          "command" = "";
						          "countdown_seconds" = 0;
						          "label" = "";
						          "variant" = "destructive";
						          "action" = "shutdown";
						          "enabled" = true;
						        }
						        {
						          "label" = "";
						          "lockscreen_shortcut" = "";
						          "variant" = "default";
						          "action" = "logout";
						          "countdown_seconds" = 0;
						          "shortcut" = "2";
						          "command" = "";
						          "enabled" = true;
						          "glyph" = "";
						        }
						        {
						          "command" = "";
						          "countdown_seconds" = 0;
						          "enabled" = true;
						          "glyph" = "";
						          "lockscreen_shortcut" = "";
						          "shortcut" = "4";
						          "action" = "reboot";
						          "label" = "";
						          "variant" = "default";
						        }
						      ];
						      "grid" = true;
						      "grid_columns" = 2;
						    };
						    "card_borders" = true;
						    "readline_shortcuts" = false;
						    "greeter_sync" = {
						      "auto_sync" = false;
						    };
						    "launcher" = {
						      "layout" = "full";
						      "pinned" = [];
						      "show_app_origin_indicator" = true;
						      "panels" = {
						        "ignored" = [
						          "polkit"
						          "setup-wizard"
						          "test"
						          "launcher"
						        ];
						      };
						      "app_grid" = true;
						      "auto_paste" = "auto";
						      "categories" = true;
						      "category_icons_only" = true;
						      "provider_prefix" = "/";
						      "search_position" = "top";
						      "show_session_button" = true;
						      "show_settings_button" = true;
						      "colorize_icons" = false;
						      "compact" = false;
						      "default_view" = "all";
						      "fetch_exchange_rates" = true;
						      "ignore_mouse" = false;
						      "show_app_actions" = false;
						      "show_icons" = true;
						      "show_navigation_labels" = true;
						      "sort_by_usage" = false;
						      "track_usage" = false;
						      "width" = 560;
						      "dmenu" = {};
						    };
						    "panel" = {
						      "floating_layer" = "overlay";
						      "launcher_placement" = "floating";
						      "polkit_position" = "center";
						      "session_position" = "auto";
						      "wallpaper_show_names" = true;
						      "border_width" = 0;
						      "list_item_background" = false;
						      "open_near_click_clipboard" = false;
						      "open_near_click_wallpaper" = false;
						      "shadow" = true;
						      "borders" = true;
						      "floating_offset" = 8;
						      "open_near_click_launcher" = false;
						      "open_near_click_session" = true;
						      "session_placement" = "floating";
						      "transparency_mode" = "soft";
						      "border_color" = "outline_variant";
						      "clipboard_position" = "center";
						      "control_center_position" = "auto";
						      "launcher_position" = "auto";
						      "open_near_click_control_center" = false;
						      "polkit_placement" = "floating";
						      "wallpaper_placement" = "attached";
						      "wallpaper_position" = "auto";
						      "clipboard_placement" = "floating";
						      "control_center_placement" = "floating";
						    };
						    "screenshot" = {
						      "quality" = 90;
						      "show_region_hint" = true;
						      "skip_annotate_on_copy_save" = false;
						      "annotate" = false;
						      "confirm_region" = false;
						      "filename_pattern" = "";
						      "freeze_screen" = true;
						      "region_border_width" = 2;
						      "show_region_dimensions" = true;
						      "format" = "png";
						      "remember_last_region" = false;
						      "save_to_file" = true;
						      "show_cursor" = false;
						      "region_dim_opacity" = 0.6499999761581421;
						      "append_mode_suffix" = true;
						      "pipe_command" = "";
						      "pipe_to_command" = false;
						      "region_modifier" = "none";
						      "copy_to_clipboard" = true;
						      "delete_clears_clipboard" = true;
						      "directory" = "";
						    };
						    "shadow" = {
						      "direction" = "down";
						      "alpha" = 0.550000011920929;
						    };
						    "window_switcher" = {
						      "style" = "compact";
						      "colorize_icons" = true;
						      "current_workspace_only" = false;
						      "mru" = true;
						      "show_all_outputs" = true;
						      "show_app_icon" = true;
						      "show_caption" = true;
						      "show_count" = true;
						    };
						    "app_icon_source" = "desktop";
						    "clipboard_enabled" = true;
						    "password_style" = "default";
						    "polkit_agent" = false;
						    "clipboard_history_max_entries" = 100;
						    "external_ip_enabled" = false;
						    "popup_borders" = true;
						    "screen_time_enabled" = false;
						    "settings_show_advanced" = true;
						    "setup_wizard_enabled" = true;
						    "shared_gl_context" = true;
						    "umbriel_overview_type_to_launch_enabled" = false;
						    "launch_apps_custom_command" = "";
						    "settings_expand_all_groups" = false;
						    "show_close_buttons" = true;
						    "telemetry_enabled" = false;
						    "animation" = {
						      "enabled" = true;
						      "speed" = 1;
						    };
						    "mpris" = {
						      "blacklist" = [];
						    };
						    "privacy" = {
						      "cam_filter_regex" = "";
						      "mic_filter_regex" = "";
						      "screen_filter_regex" = "";
						    };
						    "font_family" = "Iosevka NFM";
						    "input_borders" = true;
						    "offline_mode" = false;
						    "umbriel_audio_provider_enabled" = false;
						    "polkit_colorize_icons" = false;
						    "popup_shadows" = true;
						    "button_borders" = true;
						  };
						  "audio" = {
						    "enable_power_sounds" = true;
						    "sound_volume" = 0.5;
						    "spectrum_frame_rate" = 60;
						    "application_volume_sinks" = [];
						    "colorize_icons" = false;
						    "enable_overdrive" = false;
						    "enable_screenshot_sounds" = true;
						    "enable_sounds" = true;
						    "enable_volume_sounds" = true;
						    "sound_theme" = "freedesktop";
						    "enable_notification_sounds" = true;
						  };
            	      };
            	    };
            	    xdg.mimeApps = {
            	      enable = true;
            	      defaultApplications = {
            	        "application.json" = "vim.desktop";
            	        "audio/mpeg" = "vlc.desktop";
            	        "text/html" = "librewolf.desktop";
            	        "text/plain" = "vim.desktop";
            	        "video/mp4" = "vlc.desktop";
            	        "x-scheme-handler/about" = "librewolf.desktop";
            	        "x-scheme-handler/http" = "librewolf.desktop";
            	        "x-scheme-handler/https" = "librewolf.desktop";
            	        "x-scheme-handler/unknown" = "librewolf.desktop";
            	      };
            	    };
            	    xdg.configFile."mimeapps.list".force = true;
            };
          }
          (
          	{pkgs, ...}:
          	{
          		environment.systemPackages = [
          			fjordlauncher.packages.${pkgs.stdenv.hostPlatform.system}.fjordlauncher
          		];
          	}
          )
         ];
       };
      };
  };
}
