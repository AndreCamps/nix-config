{ ... }:

{
  # Gerenciamento de energia (use apenas um: power-profiles-daemon OU tlp)
  services.power-profiles-daemon.enable = true;
  # services.tlp.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;
}
