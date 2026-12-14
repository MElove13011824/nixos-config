{ config, lib, pkgs, ... }:
let
  # ── Size of the menu window ─────────────────────────────────────────────
  width  = 400;
  height = 200;

  # ── Palette ─────────────────────────────────────────────────────────────
  bg       = "#0d0d0d";
  border   = "#2a2a2a";
  dim      = "#6b6b6b";
  selected = "#ffffff";
  rowBg    = "#171717";

  # ── Entries (top to bottom). `accent` colors the marker bar on the left ─
  actions = [
    { label = "shutdown"; text = "Shutdown"; key = "s"; cmd = "systemctl poweroff";             accent = "#e5666b"; }
    { label = "reboot";   text = "Reboot";   key = "r"; cmd = "systemctl reboot";               accent = "#e0a458"; }
    { label = "suspend";  text = "Sleep";    key = "u"; cmd = "systemctl suspend";              accent = "#8b9cf4"; }
    { label = "logout";   text = "Logout";   key = "e"; cmd = "hyprctl dispatch 'hl.dsp.exit()'"; accent = "#6fcf97"; }
  ];

  # Per-entry accent marker (only visible when selected)
  accentCss = a: ''
    #${a.label}:hover,
    #${a.label}:focus {
      border-left-color: ${a.accent};
    }
  '';

  css = ''
    * {
      background-image: none;
      font-family: "JetBrainsMono Nerd Font", monospace;
    }

    window {
      background-color: ${bg};
      border: 1px solid ${border};
      border-radius: 12px;
    }

    button {
      background-color: transparent;
      color: ${dim};
      font-size: 14px;
      letter-spacing: 2px;
      border: none;
      border-left: 2px solid transparent;
      border-radius: 6px;
      margin: 2px 10px;
      box-shadow: none;
      outline-style: none;
      transition: all 180ms ease-in-out;
    }

    /* Selected row: brighter text, subtle background, accent bar,
       and the text slides slightly to the left. The extra right padding
       moves the centered text by half its value (about 12px here). */
    button:hover,
    button:focus {
      background-color: ${rowBg};
      color: ${selected};
      padding-right: 24px;
    }

    button:active {
      background-color: #1f1f1f;
    }
  '' + lib.concatMapStrings accentCss actions;

  # ── Launcher: toggles the menu and centers a 400x200 window ─────────────
  powermenu = pkgs.writeShellApplication {
    name = "powermenu";
    runtimeInputs = [ pkgs.wlogout pkgs.jq pkgs.procps ];
    text = ''
      # pressing the key again closes the menu
      if pgrep -x wlogout >/dev/null; then
        pkill -x wlogout
        exit 0
      fi

      # logical size of the focused monitor
      read -r mw mh < <(hyprctl -j monitors | jq -r '.[] | select(.focused) | "\((.width / .scale) | floor) \((.height / .scale) | floor)"')

      side=$(( (mw - ${toString width}) / 2 ))
      vert=$(( (mh - ${toString height}) / 2 ))

      exec wlogout -b 1 -L "$side" -R "$side" -T "$vert" -B "$vert"
    '';
  };
in
{
  home.packages = [ powermenu ];

  programs.wlogout = {
    enable = true;

    layout = map (a: {
      label = a.label;
      action = a.cmd;
      text = "${a.text}  (${a.key})";
      keybind = a.key;
    }) actions;

    style = css;
  };
}