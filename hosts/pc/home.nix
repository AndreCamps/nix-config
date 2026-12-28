{ pkgs, ... }:
{
  imports = [
    ../../home.nix
  ];

  # Tudo aqui é somado ao home.packages do ../../home.nix
  home.packages = with pkgs; [
    libreoffice-fresh
    qbittorrent
    imagemagick
    pandoc
  ];
}
