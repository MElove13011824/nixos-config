{ pkgs, ... }:
{
  programs.seahorse.enable = true;
  services = {
    gnome.gnome-keyring.enable = true;

    gvfs.enable = true;
    gnome = {
      tinysparql.enable = true;
    };
    dbus.enable = true;
    fstrim.enable = true;

    # needed for GNOME services outside of GNOME Desktop
    dbus.packages = with pkgs; [
      
      gnome-settings-daemon
    ];
  };
}
