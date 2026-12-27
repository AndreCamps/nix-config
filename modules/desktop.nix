{ pkgs, ... }:

{
  # Aceleração gráfica base (Mesa/Vulkan/OpenGL)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Compositor Wayland (troque ou descomente conforme o que usar)
  programs.niri.enable = true;
  # programs.hyprland = { enable = true; withUWSM = true; };
  # programs.sway.enable = true;

  # Barra/Shell e Display Manager (escolha apenas um DM se quiser tela de login)
  # programs.dux-shell.enable = true;
  # services.displayManager.ly.enable = true;
  # services.displayManager.sddm = { enable = true; wayland.enable = true; };

  # Portais XDG (compartilhamento de tela, seletor de arquivos e Flatpak)
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Fontes globais (ícones de terminal e emojis)
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  # Apps gráficos essenciais
  environment.systemPackages = with pkgs; [
    kitty
    firefox
    wl-clipboard
  ];

  # Compatibilidade com binários externos e rede local (descomente se usar)
  # services.flatpak.enable = true;
  # programs.appimage = { enable = true; binfmt = true; };
  # programs.nix-ld.enable = true;
  # services.printing.enable = true;
  # services.avahi = { enable = true; nssmdns4 = true; openFirewall = true; };
}
