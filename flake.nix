{
  description = "Configuração NixOS multi-host";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      # Função que monta qualquer máquina combinando base geral + pasta do host
      mkHost = hostName: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs hostName; };
        modules = [
          # 1. Base GERAL (aplicada automaticamente em vm, pc, notebook...)
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            # Descomente quando criar o arquivo ./home.nix:
            # home-manager.users.andrec = import ./home.nix;
          }

          # 2. Perfil ESPECÍFICO da máquina
          ./hosts/${hostName}
        ];
      };
    in
    {
      nixosConfigurations = {
        vm = mkHost "vm";
        # pc = mkHost "pc";
        # notebook = mkHost "notebook";
      };
    };
}
