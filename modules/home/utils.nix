{ config, pkgs, ... }:

{


  home.packages = with pkgs; [
    # Version control
    git
    git-lfs
    tig

    # Terminal utilities
    htop
    bottom
    ripgrep
    fd
    fzf
    bat
    eza
    dust
    procs

    # Networking
    curl
    wget
    nmap

    # System utilities
    file
    which
    tree
    jq
    yq
    dos2unix

    # Compression
    zip
    unzip
    p7zip

    # Process management
    psmisc
    lsof
  ];
}
