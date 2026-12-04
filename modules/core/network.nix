{ pkgs, host, ... }:
{
  networking = {
    hostName = "newbie";
 

 interfaces.enp14s0 = {
    ipv4.addresses = [{
      address = "192.168.0.210";
      prefixLength = 24;
    }];
    ipv6.addresses = [{
      address = "2a02:8070:9981:1340::210";
      prefixLength = 64;
    }];
  };

  interfaces.wlp15s0 = {
    ipv4.addresses = [{
      address = "192.168.0.211";
      prefixLength = 24;
    }];
    ipv6.addresses = [{
      address = "2a02:8070:9981:1340::211";
      prefixLength = 64;
    }];
  };

  defaultGateway = {
    address = "192.168.0.1";
    interface = "enp14s0";
  };

  defaultGateway6 = {
    address = "2a02:8070:9981:1340::1";
    interface = "enp14s0";
  };	
	    


    networkmanager.enable = true;
    nameservers = [
      "8.8.8.8"
      "8.8.4.4"
      "1.1.1.1"
    ];
    firewall = {
      enable = true;
      allowedTCPPorts = [
        22
        80
        443
        5222
        6881
        8090
        59010
        59011
      ];
      allowedUDPPorts = [
        59010
        16172
        59011
      ];
    };
  };

  environment.systemPackages = with pkgs; [ networkmanagerapplet ];
}
