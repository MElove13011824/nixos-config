{ ... }:
{
  imports = [
#    ./alacritty.nix
    ./awww.nix
    ./nvim.nix
    ./kde.nix
    ./utils.nix
#    ./proton.nix
    ./aseprite/aseprite.nix           # pixel art editor
    ./audacious.nix                   # music player
    ./bat.nix                         # better cat command
    ./browser.nix                     # firefox based browser
    ./btop.nix                        # resouces monitor 
    ./cava.nix                        # audio visualizer
    ./discord.nix                     # discord
    ./fastfetch.nix                   # fetch tool
    ./flow.nix   
    ./waypaper.nix                    # wallpaper                     # terminal text editor
    ./fzf.nix                         # fuzzy finder
    ./gaming.nix                      # packages related to gaming
    ./ghostty.nix                     # terminal
    ./git.nix                         # version control
    ./gnome.nix                       # gnome apps
    ./gtk.nix                         # gtk theme
    ./home.nix                        # additional home packages
    ./hyprland.nix                    # Hyprland user configuration
    ./kitty.nix                       # terminal
    ./lazygit.nix
    ./micro.nix                       # nano replacement
    ./nemo.nix                        # file manager
    ./nix-search/nix-search.nix       # TUI to search nixpkgs
    ./obsidian.nix
    ./p10k/p10k.nix
    ./packages                        # other packages
    ./retroarch.nix  
   # ./scripts/scripts.nix             # personal scripts
    ./ssh.nix                         # ssh config
    ./superfile/superfile.nix         # terminal file manager
    ./obsidian.nix
    # ./viewnior.nix                    # image viewer
    ./vscode                          # Visual Studio Code
    ./rofi.nix
    ./xdg-mimes.nix                   # xdg config
    ./zsh                             # shell
    ./wlogout.nix
    
  ];
}