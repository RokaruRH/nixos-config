{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # SHA256SUMS.txt последних стабильных релизов GitHub-приложений
    # (pkgs/github-apps). Файл меняется только с выходом нового релиза,
    # поэтому хеш в flake.lock стабилен (JSON из API менялся постоянно
    # из-за download_count).
    sculptforge-release = {
      url = "file+https://github.com/islandmed/SculptForge/releases/latest/download/SHA256SUMS.txt";
      flake = false;
    };
    texturecraft-release = {
      url = "file+https://github.com/storytold/texturecraft/releases/latest/download/SHA256SUMS.txt";
      flake = false;
    };

    # Techno Player: ветка Player локального репозитория (modules/player.nix).
    techno-player = {
      url = "git+file:///home/rokaru/Apps/Techno-Studio-Lite?ref=Player";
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
