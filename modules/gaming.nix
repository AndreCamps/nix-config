{ pkgs, ... }:

{
  # Steam + Proton-GE declarativo
  # Isso exporta automaticamente STEAM_EXTRA_COMPAT_TOOLS_PATHS,
  # fazendo o Proton-GE aparecer pronto no Steam e no Heroic.
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  # Módulos nativos (melhor que pôr solto em packages por causa das permissões)
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Garante que o Heroic enxergue o Proton-GE mesmo se você desativar o Steam depois
  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "${pkgs.proton-ge-bin.steamcompattool}";
  };

  environment.systemPackages = with pkgs; [
    # Heroic com suporte a gamemode e gamescope dentro do ambiente FHS dele
    (heroic.override {
      extraPkgs = pkgs: [
        pkgs.gamemode
        pkgs.gamescope
      ];
    })

    # Launchers e Wine
    wineWow64Packages.stable # Se der erro de nome no seu nixpkgs, troque para wineWowPackages.stable
    winetricks
    vulkan-tools
    # protonup-qt       # Opcional: só precisa se quiser baixar outras versões de Proton manualmente

    # Emuladores (descomente os que realmente for jogar no PC)
   # dolphin-emu
   # pcsx2
  ];
}
