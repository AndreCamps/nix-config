{
  description = "Configuração NixOS multi-host";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations = {
      vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          ./hosts/vm
        ];
      };

      # Depois, quando for para o PC real, basta descomentar e criar hosts/pc/:
      # pc = nixpkgs.lib.nixosSystem {
      #   system = "x86_64-linux";
      #   modules = [
      #     ./configuration.nix
      #     ./hosts/pc
      #   ];
      # };
    };
  };
}
