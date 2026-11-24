# Build with: nixos-rebuild switch --flake .#<host>
{
  description = "Personal NixOS flake configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stormy = {
      url = "github:ashish0kumar/stormy";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nixvim,
      stormy,
      ...
    }@inputs:
    let
      mkHost =
        hostName:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs nixvim stormy;
          };
          modules = [
            ./hosts/${hostName}/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "hm-backup";
                extraSpecialArgs = {
                  inherit inputs nixvim;
                };
                users.vertex = {
                  imports = [
                    ./hosts/${hostName}/users/vertex/home.nix
                  ];
                };
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        thinker = mkHost "thinker"; # ThinkPad T480s
        octopamine = mkHost "octopamine"; # Home Desktop
      };
    };
}
