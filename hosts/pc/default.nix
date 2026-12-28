{pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/grub.nix
    ../../modules/desktop.nix
    ../../modules/dev.nix
    ../../modules/nvidia.nix
    ../../modules/gaming.nix
  ];

  system.stateVersion = "26.11";
}
