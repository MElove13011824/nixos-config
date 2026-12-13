{ ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    # Hyprland and UWSM are provided by the NixOS module.
    package = null;
    portalPackage = null;
    systemd.enable = false;

    xdg.configFile."hypr/hyprland.lua".source = ./hypr/hyprland.lua;
    xdg.configFile."hypr/keybinds.lua".source = ./hypr/keybinds.lua;
    
    settings.input = {
      # Example input settings
      kb_layout = "de";
      kb_options = "caps:escape";
    };




  };
}
