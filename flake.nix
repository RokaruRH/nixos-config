{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Последние стабильные релизы GitHub-приложений (pkgs/github-apps).
    sculptforge-release = {
      url = "file+https://api.github.com/repos/islandmed/SculptForge/releases/latest";
      flake = false;
    };
    texturecraft-release = {
      url = "file+https://api.github.com/repos/storytold/texturecraft/releases/latest";
      flake = false;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      username = "rokaru";
      hostname = "nixos";
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs username hostname;
        };
        modules = [
          { nixpkgs.overlays = import ./overlays; }
          ./hosts/nixos.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.${username} = import ./home/main.nix;
            home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = {
              inherit inputs username;
            };
          }
        ];
      };
    };
}
