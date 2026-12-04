{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Multimedia
    audacity
    blanket
    gimp
    obs-studio
    pavucontrol
    soundwireserver
    video-trimmer
    vlc

    ## Office
    libreoffice
    gnome-calculator

    ## Utility
    dconf-editor
    gnome-disk-utility
    mission-center # GUI resources monitor
    polybar
    zenity

    ## Level editor
    ldtk
    tiled
  ];
}
