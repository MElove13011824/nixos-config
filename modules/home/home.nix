{ pkgs, inputs, ... }:
{

  home.packages = with pkgs; [
  google-chrome
  gnome-notes
  dialect
  neovim
  clang-tools
  gcc
    gdb
    cmake
  localsend
  anytype
  flatpak
  mesa
  yazi
  ncmpcpp
  mpvpaper  
  blender
  scrcpy
  nautilus
  kdePackages.dolphin  

#    spicetify
    tty-clock
  
  ulauncher
#language learning
  brightnessctl
  goldendict-ng
  calibre
#  stardict
  iperf3
  rmpc
  woeusb
  
      spotdl
      gallery-dl
    codex
    mpv
    yt-dlp
    freetube
     wofi
    super-productivity
    freeciv
    cmus
    anki
    #Piano

    alsa-utils
    usbutils
#    aseqdump
#    fluidsynth
#    soundfont-fluid
    qjackctl
    jack2
#    lmms
    a2jmidid
    vmpk
    ardour
    musescore
#    carla
#    zynaddsubfx
#    yoshimi
    
    
    # Browsers
    tor-browser
    ranger
    cliphist        
    # Communication
    signal-desktop
    
    # Torrent clients
  #  transmission-gtk
    
    # GNOME applications
    gedit
    gnome-calculator
    gnome-calendar
    gnome-clocks
    gnome-contacts
    gnome-maps
    gnome-music
    gnome-weather
    
    nautilus
    evince
    eog
    totem
    cheese
    gnome-font-viewer
    gnome-disk-utility
    gnome-system-monitor
    gnome-terminal
    file-roller
    gnome-characters
    gnome-logs
    simple-scan
    gnome-screenshot
    gnome-sound-recorder
    seahorse
    gnome-tweaks
    dconf-editor
    gnome-text-editor
    gnome-software
    baobab
    epiphany
    gnome-boxes
    gnome-connections
    gnome-usage
    
    # Additional GNOME utilities
    gthumb
    gitg
    ghex
    geary
    polari
    fractal
    rygel
    gnome-podcasts
  ];
}
