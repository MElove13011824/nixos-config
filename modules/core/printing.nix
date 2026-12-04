{config, pkgs, ... }:


{# Enable printing support
services.printing = {
  enable = true;            # turns on CUPS
  drivers = [ pkgs.hplip ]; 
  };
}
