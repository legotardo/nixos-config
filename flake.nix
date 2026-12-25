{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dotfiles = {
      url = "github:legotardo/dotfiles";
      flake = false;
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    dotfiles,
    nix-flatpak,
    ...
  } @ inputs: {
    nixosConfigurations.qemu = nixpkgs.lib.nixosSystem {
      modules = [
        ./qemu/configuration.nix
        home-manager.nixosModules.default
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            extraSpecialArgs = {inherit dotfiles;};
            users.luiz = ./home.nix;
            sharedModules = [nix-flatpak.homeManagerModules.nix-flatpak];
          };
        }
      ];
    };
  };
}
