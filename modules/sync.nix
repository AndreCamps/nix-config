{ ... }:

{
  services.tailscale.enable = true;

  services.syncthing = {
    enable = true;
    user = "andrec";
    dataDir = "/home/andrec";
    configDir = "/home/andrec/.config/syncthing";
  };
}
