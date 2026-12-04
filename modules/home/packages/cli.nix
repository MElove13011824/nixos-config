{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Better core utils
    duf                               # disk information
    eza                               # ls replacement
    fd                                # find replacement
    gping                             # ping with a graph
    gtrash                            # rm replacement, put deleted files in system trash
    hexyl                             # hex viewer
    man-pages                         # extra man pages
    ncdu                              # disk space
    ripgrep                           # grep replacement
    tldr

    ## Tools / useful cli
    aoc-cli                           # Advent of Code command-line tool
    asciinema
    asciinema-agg
    binsider
    bitwise                           # cli tool for bit / hex manipulation
    broot                             # tree files view
    caligula                          # User-friendly, lightweight TUI for disk imaging
    hyperfine                         # benchmarking tool
    pastel                            # cli to manipulate colors
    swappy                            # snapshot editing tool
    tdf                               # cli pdf viewer
    tokei                             # project line counter
    # translate-shell                   # cli translator - disabled due to Python deps
    woomer
    # yt-dlp-light                      # disabled due to Python deps

    ## TUI
    # epy                               # ebook reader
    gtt                               # google translate TUI
    programmer-calculator
    smassh                            # typing test in the terminal
    toipe                             # typing test in the terminal
    tomato-c                          # TUI pomodoro timer
    ttyper                            # cli typing test

    ## Monitoring / fetch
    htop
    fastfetch
    nitch                             # systhem fetch util
    onefetch                          # fetch utility for git repo
    starfetch                         # cute star-themed system fetch
    wavemon                           # monitoring for wireless network devices

    ## Fun / screensaver
    asciiquarium-transparent
    cbonsai
    cmatrix
    cool-retro-term                   # retro terminal emulator with CRT effects
    countryfetch
    cowsay
    figlet
    fortune
    kalker                            # terminal calculator with nice formatting
    lavat
    lolcat
    macchina                          # system fetch with customizable themes
    pipes
    sl
    tree                              # directory tree display
    tty-clock
    unimatrix                         # matrix-style terminal screensaver

    ## Multimedia
    # ani-cli                           # disabled due to Python deps
    imv
    lowfi
    mpv

    ## Utilities
    entr                              # perform action when file change
    file                              # Show file information
    jq                                # JSON processor
    killall
    libnotify
    mimeo
    openssl
    pamixer                           # pulseaudio command line mixer
    playerctl                         # controller for media players
    poweralertd
    unzip
    wget
    wl-clipboard                      # clipboard utils for wayland (wl-copy, wl-paste)
    xdg-utils

    ## Bluetooth utilities
    bluetuith                         # TUI bluetooth manager
    bluez-tools                       # command line bluetooth tools

    winetricks
    wineWowPackages.waylandFull
  ];
}
