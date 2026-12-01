{
  description = "NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    noctalia.url = "github:noctalia-dev/noctalia-shell";
    noctalia.inputs.nixpkgs.follows = "nixpkgs";
    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      lanzaboote,
      ...
    }@inputs:
    let
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        nucleus = lib.nixosSystem {
          modules = [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/nucleus
            home-manager.nixosModules.home-manager
            {
              home-manager.users.ebbe = import ./hosts/nucleus/home.nix;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = {
                inherit inputs;
              };
            }
          ];
        };

        orbit = lib.nixosSystem {
          modules = [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/orbit
            home-manager.nixosModules.home-manager
            {
              home-manager.users.ebbe = import ./hosts/orbit/home.nix;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = {
                inherit inputs;
              };
            }
          ];
        };

        ion = lib.nixosSystem {
          modules = [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/ion
            home-manager.nixosModules.home-manager
            {
              home-manager.users.ebbe = import ./hosts/ion/home.nix;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = {
                inherit inputs;
              };
            }
          ];
        };

        zenith = lib.nixosSystem {
          modules = [
            lanzaboote.nixosModules.lanzaboote
            ./hosts/zenith
            home-manager.nixosModules.home-manager
            {
              home-manager.users.ebbe = import ./hosts/zenith/home.nix;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = {
                inherit inputs;
              };
            }
          ];
        };
      };
    };
}
