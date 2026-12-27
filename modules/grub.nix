{ lib, ... }:

{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;

  boot.loader.grub = {
    enable = true;
    device = lib.mkDefault "nodev";
    efiSupport = lib.mkDefault true;
    useOSProber = lib.mkDefault true;
    configurationLimit = lib.mkDefault 10;
  };
}
