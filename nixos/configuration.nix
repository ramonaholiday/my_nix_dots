{ config, pkgs, inputs, ... }:

{

  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];


  networking.hostName = "nixos";
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Bucharest";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ro_RO.UTF-8";
    LC_IDENTIFICATION = "ro_RO.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.displayManager = {
  	defaultSession = "hyprland";
  	sddm = {
  		enable = true;
  		theme = "catppuccin-mocha-mauve";
  		wayland.enable = true;
  	};
  };

  /*qt = {
  	enable = true;
  	style = "breeze";
  	platformTheme = "kde";
  };
  
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = with pkgs; [
      kdePackages.akonadi
      kdePackages.akregator
      kdePackages.discover
      kdePackages.dolphin
      kdePackages.kate
      kdePackages.kmail
      kdePackages.konsole
      kdePackages.kontact
      kdePackages.ktnef
      kdePackages.kwallet
      kdePackages.kwalletmanager
      kdePackages.merkuro
      kdePackages.plasma-systemmonitor
      kdePackages.spectacle
      kdePackages.systemsettings
  ];*/

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };
    security.pam.services.swaylock = {};
    # programs.waybar.enable = true;

    xdg.portal = {
    	enable = true;
    	extraPortals = with pkgs; [
    		xdg-desktop-portal-hyprland
    	];
    };

    services.cachix-agent.enable = true;
    nix.settings = {
    	substituters = [
    		"https://noctalia.cachix.org"
              ];
    	trusted-public-keys = [
    		"noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    	];
    };

    services.xserver.enable = true;
    #services.xserver.windowManager.i3.enable = true;
    services.xserver.xkb = {
      layout = "us,ro(std)";
      variant = "";
      options = "grp:alt_shift_toggle";
    };

	services.ipp-usb = {
		enable = true;
	};
    services.printing = {
    	enable = true;
    	drivers = with pkgs; [
    		cups-browsed
    		cups-filters
    		hplip
    		hp-unified-linux-driver
    	];
    };
    hardware.printers = {
      ensurePrinters = [
        {
          name = "HP_Laser_107r";
          location = "Home";
          deviceUri = "usb://HP/Laser%20103%20107%20108?serial=CNB1N1ZC4T";
          model = "HP/hp-tango.ppd.gz";
          ppdOptions = {
            PageSize = "A4";
          };
        }
      ];
      ensureDefaultPrinter = "HP_Laser_107r";
    };
    environment.etc."ipp-usb/quirks/99-local.conf".text = ''
      [HP Inc. HP Laser 107a]
      blacklist = false
    '';
    environment.etc."ipp-usb/quirks/blacklist.conf".text = ''
		# ipp-usb quirks file -- blacklisted devices
		
		# This device has IPP-over-USB interfaces, but responds HTTP 404 Not found
		# status to all requests
		[HP Inc. HP Laser MFP 135a]
		  blacklist = false
		
		# And this device has the same problem
		[HP Inc. HP Laser 107a]
		  blacklist = false
    '';
    
    
    services.blueman.enable = true;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
    };

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

  	programs.obs-studio.enableVirtualCamera = true;
	programs.obs-studio = {
	    enable = true;
	    plugins = with pkgs.obs-studio-plugins; [
	        obs-backgroundremoval
	        obs-gstreamer
	        obs-pipewire-audio-capture
	        obs-vaapi
	        obs-vkcapture
	        wlrobs
	    ];
          };

	#DO NOT CHANGE THE USERNAME
	#DO NOT CHANGE THE USERNAME
	#DO NOT CHANGE THE USERNAME
	#DO NOT CHANGE THE USERNAME
	#DO NOT CHANGE THE USERNAME
    users.users."asusx515ea" = {
      isNormalUser = true;
      description = "Asus X515EA";
      extraGroups = [
        "kvm"
        "lpadmin"
        "networkmanager"
        "wheel"
      ];
    };
    
    programs.zsh = {
      enable = true;
      ohMyZsh = {
      	enable = true;
      	plugins = [''
      		z
      		zsh-autosuggestions
      	''];      	
      };
    };

    nixpkgs.config.allowUnfree = true;

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    /*programs.starship = {
      enable = true;
      settings = {
        add_newline = true;
        command_timeout = 1300;
        scan_timeout = 50;
        format = "$all$nix_shell$nodejs$lua$golang$rust$php$git_branch$git_commit$git_state$git_status\n$username$hostname$directory";
        character = {
          success_symbol = "[](bold green) ";
          error_symbol = "[✗](bold red) ";
        };
      };
    };*/
    
    environment.systemPackages = with pkgs; [
	    adwsteamgtk
   		#anyrun
    	ardour
    	brightnessctl
    	cava
    	catppuccin-cursors
    	cbonsai
    	cmatrix
    	cowsay
    	durdraw
	    extremetuxracer
	    fastfetch
	    figlet
	    gcc
	    geode-cli
	    git
	    github-cli
	    htop
	    hyfetch
	    hypridle
	    #hyprlauncher
	    hyprlock
	    hyprpaper
	    hyprpicker
	    hyprpolkitagent
	    hyprshot
	    hyprshutdown
	    hyprsunset
	    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
        jq
	    kdePackages.kamoso
	    kdePackages.kdenlive
	    kdePackages.kmines
	    kitty
	    krita
	    lavat
	    libreoffice
	    librewolf
	    links2
	    luciole
	    mako
	    micro
	    nix-search-tv
	    papirus-icon-theme
	    pfetch
	    python3
	    qbittorrent
	    ranger
	    sl
	    #starship
	    supertux
	    supertuxkart
	    swayidle
	    swaylock
	    toilet
	    tree
	    tty-clock
        unzip
        usbutils
	    vim
	    vimPlugins.auto-pairs
	    vlc
	    vmpk
	    wget
	    wine
	    wl-clipboard
	    xwayland-satellite
    (pkgs.catppuccin-sddm.override {
          flavor = "mocha";
          accent = "mauve";
        })
   ];

  fonts = {
  	packages = with pkgs; [
    	nerd-fonts.iosevka
    ];
    fontconfig = {
    	defaultFonts = {
    		serif = [
    			"Iosevka Nerd Font"
    		];
    		sansSerif = [
    			"Iosevka Nerd Font"
    		];
    		monospace = [
    			"Iosevka Nerd Font Mono"
    		];
    	};
    };
  };

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    zulu27
   	# Add any missing dynamic libraries for unpackaged programs.
   ];

  system.stateVersion = "26.05";

}
