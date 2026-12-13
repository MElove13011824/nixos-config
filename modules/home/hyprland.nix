{ config, pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    # Hyprland and UWSM are provided by the NixOS module.
    package = null;
    portalPackage = null;
    systemd.enable = false;  
  
    settings.input = {
      # Example input settings
      kb_layout = "de";
      kb_options = "caps:escape";
    };
    };
    
    xdg.configFile."hypr/hyprland.lua".source = ./hypr/hyprland.lua;
    xdg.configFile."hypr/keybinds.lua".source = ./hypr/keybinds.lua;



} 

