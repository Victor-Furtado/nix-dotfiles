{
  description = "NixOS and Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/0dc498bfe49b";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      system = "x86_64-linux";

      # Modules shared by every host: Home Manager wired into NixOS.
      defaultModules = [
        { _module.args = { inherit inputs; }; }
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "hm-backup";
        }
      ];

      mkSystem = extraModules:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = defaultModules ++ extraModules;
        };
    in {
      nixosConfigurations = {
        laptop = mkSystem [ ./hosts/laptop ];
      };
    };
}
