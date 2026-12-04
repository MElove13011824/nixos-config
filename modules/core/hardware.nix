{ pkgs, ... }:
{

  hardware = {
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        mesa
        mesa.drivers
        mesa-demos
        egl-wayland
        intel-media-driver
    #    ( intel-vaapi-driver.override { enableHybridCodec = true; })
    #    intel-vaapi-driver
        libvdpau-va-gl
      ];
    };
  };
  hardware.enableRedistributableFirmware = true;
}
