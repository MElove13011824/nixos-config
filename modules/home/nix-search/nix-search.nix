{ pkgs, ... }:
{
  home.packages = with pkgs; [ nix-search-tv ];

  xdg.configFile."nix-search-tv/config.json".source = ./config.json;
}
