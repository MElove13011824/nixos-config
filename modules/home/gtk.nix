{ config, pkgs, lib, ... }:
{

qt = {
    enable = true;
  };



  
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.caskaydia-cove
    nerd-fonts.symbols-only
    twemoji-color-font
    noto-fonts-color-emoji
    fantasque-sans-mono
  
    # KDE icon themes (Breeze is default KDE; Papirus is popular alternative)
    #libsForQt5.breeze-icons  # Breeze icons
    # Optional: kvantum for advanced Qt styling if you want to theme beyond icons
    #libsForQt5.qtstyleplugin-kvantum
    #    kvantum

    maple-mono.truetype-autohint
  ];
  gtk = {
    enable = true;
    #iconTheme = {
     # name = "Papirus-Dark";
     # package = pkgs.papirus-icon-theme.override { color = "black"; };
    #};
    cursorTheme = lib.mkForce {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 20;
    };
  };

  home.pointerCursor = lib.mkForce {
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 20;
  };
}
