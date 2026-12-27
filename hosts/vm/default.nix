{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ./modules/
  ];
  boot.loader.grub.efiSupport = false;
  boot.loader.grub.device = "/dev/vda"; # troque pelo disco real (lsblk)
  boot.loader.grub.useOSProber = false;
  networking.hostName = "vm";
}
