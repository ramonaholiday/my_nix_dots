{
  description = "Ramona's NixOS flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    fjordlauncher = {
          url = "github:hero-persson/FjordLauncherUnlocked";
        };
    
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    fjordlauncher,
    ...
  } @ inputs: let
    inherit (self) outputs;
  in {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./nixos/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useUserPackages = true;
            home-manager.users.asusx515ea.home.stateVersion = "26.05";
            home-manager.users.asusx515ea.imports = [
              ./home_manager/home.nix
            ];
          }
          (
          	{pkgs, ...}:
          	{
          		environment.systemPackages = [ fjordlauncher.packages.${pkgs.system}.fjordlauncher ];
          	}
          )
         ];
       };
      };
  };
}
