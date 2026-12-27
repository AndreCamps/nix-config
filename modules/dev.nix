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
}
