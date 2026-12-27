{ pkgs, ... }:

{
  # =========================================================================
  # 1. NIX, FLAKES E MANUTENÇÃO
  # =========================================================================
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;

  # =========================================================================
  # 2. REDE, FUSO HORÁRIO, IDIOMA E TECLADO
  # =========================================================================
  networking.networkmanager.enable = true;

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "pt_BR.UTF-8";

  console.keyMap = "br-abnt2";
  services.xserver.xkb = {
    layout = "br";
    variant = "";
  };

  # =========================================================================
  # 3. ÁUDIO BASE E SEGURANÇA
  # =========================================================================
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  security.polkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # =========================================================================
  # 4. USUÁRIO E SHELL PADRÃO
  # =========================================================================
  programs.zsh.enable = true;

  users.users.andrec = {
    isNormalUser = true;
    description = "Andre";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # =========================================================================
  # 5. FERRAMENTAS ESSENCIAIS DE CLI (PRESENTES EM QUALQUER MÁQUINA)
  # =========================================================================
  environment.systemPackages = with pkgs; [
    git
    stow
    curl
    wget
    unzip
    ripgrep
    fd
    btop
    starship
    zoxide
    vim
  ];

  # =========================================================================
  # 6. SSH BASE (OPCIONAL: ÚTIL PARA ACESSAR TODAS AS SUAS MÁQUINAS)
  # =========================================================================
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
    };
  };
}
