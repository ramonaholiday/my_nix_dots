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
            	        theme = {
            	          mode = "dark";
            	          source = "builtin";
            	          builtin = "Catppuccin";
            	        };
            	
            	        wallpaper = {
            	          enabled = true;
            	          default.path = "~/Pictures/nixos.jpg";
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
