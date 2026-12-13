{ pkgs, ... }:
    
{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };
     
     
  programs.hyprlock.enable = true;
  security.polkit.enable = true;
  
    environment.systemPackages = with pkgs; [
    hypridle
    hyprpaper
    hyprsunset
    hyprpicker       # run on demand, e.g. bind it to a key
    hyprpolkitagent
  ];




}
