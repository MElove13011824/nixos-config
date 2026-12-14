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
    overskride
    networkmanagerapplet
  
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

    theme = { name = "adw-gtk3-dark"; package = pkgs.adw-gtk3; };
    gtk4.extraCss = ''
    @define-color window_bg_color   #0a0a0a;
    @define-color view_bg_color     #000000;
    @define-color headerbar_bg_color #0a0a0a;
    @define-color card_bg_color     #111111;
    @define-color popover_bg_color  #111111;
    '';


  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  home.pointerCursor = lib.mkForce {
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 20;
  };
}
