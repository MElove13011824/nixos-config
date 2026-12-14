{ ... }:
{
  imports = [
    ./alacritty.nix
#    ./ghostty.nix
    ./printing.nix
    ./bootloader.nix
    ./hardware.nix
    ./hyprland.nix
    ./xserver.nix
    ./network.nix
    ./nh.nix
    ./pipewire.nix
    ./program.nix
    ./security.nix
    ./services.nix
    ./steam.nix
    ./system.nix
    ./local_ai.nix
    ./flatpak.nix
    ./user.nix
    ./virtualization.nix
    ./dms.nix
    ./code.nix
  ];
}
