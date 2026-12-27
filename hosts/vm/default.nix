# Exemplo: hosts/vm/default.nix
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/desktop.nix # Exemplo: compositor Wayland, fontes, navegador, terminal
    ../../modules/grub.nix # bootloader
  ];

  networking.hostName = "vm";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  # Específico da VM (não polui PC nem notebook)
  services.spice-vdagentd.enable = true;

  system.stateVersion = "26.11";
}
