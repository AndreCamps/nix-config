{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Produtividade e desktop
    libreoffice-fresh
    qbittorrent
    imagemagick
    pandoc

    # Opcionais da sua lista (descomente só o que realmente for usar)
    # vlc               # Se quiser além do mpv
    # ansilove
  ];
}
