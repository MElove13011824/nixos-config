{
  inputs,
  pkgs,
  ...
}:
let
  ghostty = inputs.ghostty.packages.${pkgs.system}.default;
in
{
  home.packages = [ ghostty ];

  xdg.configFile."ghostty/config".text = ''
    # Font
    font-family = "JetBrains Mono"
    font-size = 12

    # Theme
    theme = tokyonight
    background-opacity = 0.8
    background-blur-radius = 20

    cursor-style = bar
    cursor-style-blink = false

    resize-overlay = never
    copy-on-select = false
    confirm-close-surface = false
    mouse-hide-while-typing = true

    window-padding-x = 4
    window-padding-y = 6
    window-padding-balance = true
    window-padding-color = background
    window-decoration = false

    gtk-titlebar = false
    gtk-single-instance = false
    gtk-wide-tabs = false

    auto-update = off
    term = ghostty
    clipboard-paste-protection = false
  '';

  xdg.configFile."ghostty/themes/tokyonight".text = ''
    background = #1a1b26
    foreground = #c0caf5

    palette = 0=#15161e
    palette = 1=#f7768e
    palette = 2=#9ece6a
    palette = 3=#e0af68
    palette = 4=#7aa2f7
    palette = 5=#bb9af7
    palette = 6=#7dcfff
    palette = 7=#a9b1d6

    palette = 8=#414868
    palette = 9=#f7768e
    palette = 10=#9ece6a
    palette = 11=#e0af68
    palette = 12=#7aa2f7
    palette = 13=#bb9af7
    palette = 14=#7dcfff
    palette = 15=#c0caf5

    cursor-color = #c0caf5
    selection-foreground = #1a1b26
    selection-background = #364a82
  '';
}
