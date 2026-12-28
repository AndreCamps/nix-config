{ pkgs,config, lib, ... }:

{
  home.username = "andrec";
  home.homeDirectory = "/home/andrec";

  # Programas de usuário presentes em TODAS as máquinas (VM, PC e notebook)
  home.packages = with pkgs; [

    emacs-pgtk

    # Leitura e senhas
    zathura     # Já inclui suporte a PDF via MuPDF por padrão no Nixpkgs
    keepassxc

    # Navegador e terminal
    firefox
    kitty
    # alacritty  # Descomente se ainda usar além do Kitty

    # Gerenciador de arquivos + previews do Ranger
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

  # Coloca o comando `doom` direto no seu $PATH
home.sessionPath = [
  "${config.xdg.configHome}/emacs/bin"
];

# Clona o Doom automaticamente em máquinas novas (não faz nada se já existir)
home.activation.installDoomEmacs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
  if [ ! -d "${config.xdg.configHome}/emacs" ]; then
    run ${pkgs.git}/bin/git clone --depth 1 https://github.com/doomemacs/doomemacs "${config.xdg.configHome}/emacs"
  fi
'';
  programs.home-manager.enable = true;

  # Mantenha fixo na versão inicial
  home.stateVersion = "26.11";
}
