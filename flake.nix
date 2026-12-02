{
  description = "Framenix NixOS + Home Manager configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix4nvchad = {
      url = "github:nix-community/nix4nvchad";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixos-hardware,
      home-manager,
      nix4nvchad,
      spicetify-nix,
      caelestia-shell,
      ...
    }:
    let
      system = "x86_64-linux";
    in
    {
      # Format all .nix files via `nix fmt`
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations.framenix = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
        };
        modules = [
          nixos-hardware.nixosModules.framework-13-7040-amd
          ./hosts/framenix/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";

              extraSpecialArgs = {
                inherit spicetify-nix inputs;
              };

              sharedModules = [
                nix4nvchad.homeManagerModules.default
                spicetify-nix.homeManagerModules.spicetify
                caelestia-shell.homeManagerModules.default
              ];

              users.kcpru = import ./home/kcpru.nix;
            };
          }
        ];
      };
    };
}
