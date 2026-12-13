{ config, pkgs, ... }:
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;          # on older nixpkgs with Wayland: pkgs.rofi-wayland
    terminal = "${pkgs.kitty}/bin/kitty";
    font = "JetBrainsMono Nerd Font 12";

    extraConfig = {
      modi = "drun,run,window";
      show-icons = true;
      display-drun = " Apps";
      drun-display-format = "{name}";
    };

    theme = ./black.rasi;
  };
}