{ ... }:
{
  services = {
    xserver = {
      enable = true;
      xkb.layout = "de";
    };
    libinput = {
      enable = true;
    };
  };
}
