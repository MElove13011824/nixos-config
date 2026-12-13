{ pkgs, inputs, ... }:
{
  # imports = [ inputs.nix-gaming.nixosModules.default ];
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;
  hardware.bluetooth.settings = {
    General = {
      Enable = "Source,Sink,Media,Socket";
      Class = "0x000100";
      DiscoverableTimeout = 0;
      PairableTimeout = 0;
      JustWorksRepairing = "always";
      MultiProfile = "multiple";
      FastConnectable = true;
    };
    Policy = {
      AutoEnable = true;
    };
  };
  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      substituters = [
        "https://nix-community.cachix.org"
        "https://nix-gaming.cachix.org"
        "https://hyprland.cachix.org"
        "https://ghostty.cachix.org"
      ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "ghostty.cachix.org-1:QB389yTa6gTyneehvqG58y0WnHjQOqgnA+wBnpWWxns="
      ];
    };
  };
  nixpkgs = {
    overlays = [ inputs.nur.overlays.default ];
  };

  environment.systemPackages = with pkgs; [
    img2pdf
    whatsie
    texlive.combined.scheme-full
    texstudio
    quickshell
    blueman
    wget
    nodejs
    git
    firefox
    libreoffice
    bluez
  ];
  systemd.user.services.quickshell = {
   
      description = "QuickShell desktop shell";
      after = [ "graphical-session-pre.target" ];
      partOf = [ "graphical-session.target" ];
  
    serviceConfig = {
      ExecStart = "${pkgs.quickshell}/bin/quickshell";
      Restart = "always";
    };
 
      wantedBy = [ "graphical-session.target" ];

  };
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "de_DE.UTF-8";
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "24.05";
}
