{ pkgs, ... }:

{
  # Acesso a portas seriais (ESP32, Arduino e microcontroladores)
  users.users.andrec.extraGroups = [ "dialout" ];

  environment.systemPackages = with pkgs; [
    emacs-pgtk
    gcc
    gnumake
    python3
  ];

  services.tailscale.enable = true;
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "andrec";
    dataDir = "/home/andrec";
    configDir = "/home/andrec/.config/syncthing";
  };
}
