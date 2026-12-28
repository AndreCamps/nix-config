{ pkgs, ... }:

{
  home.username = "andrec";
  home.homeDirectory = "/home/andrec";

  # Programas de usuário presentes em TODAS as máquinas (VM, PC e notebook)
  home.packages = with pkgs; [
    # Leitura e senhas
    zathura     # Já inclui suporte a PDF via MuPDF por padrão no Nixpkgs
    keepassxc

    # Navegador e terminal
    firefox
    kitty
    # alacritty  # Descomente se ainda usar além do Kitty

    # Gerenciador de arquivos + previews do Ranger
    ranger
    atool
    chafa

    # Utilitários de CLI e mídia leves
    ripgrep
    fd
    fzf
    fastfetch
    htop
    mpv
    vim
    wget
    unzip
    unrar
    zip
    sshfs
    # gum
    # jp2a
  ];

  home.sessionVariables = {
    EDITOR = "emacs";
  };

  programs.home-manager.enable = true;

  # Mantenha fixo na versão inicial
  home.stateVersion = "26.11";
}
