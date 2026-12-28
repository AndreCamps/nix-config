{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/grub.nix
    ../../modules/desktop.nix
    ../../modules/dev.nix
    ../../modules/nvidia.nix
    ../../modules/gaming.nix
  ];

  networking.hostName = "pc";

  # Soma os pacotes exclusivos do PC ao home.nix raiz
  home-manager.users.andrec.imports = [
    ./packages.nix
  ];

  system.stateVersion = "26.11";
}
