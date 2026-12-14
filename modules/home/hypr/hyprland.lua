-- Hyprland configuration for NixOS

hl.env("NIXOS_OZONE_WL", "1")   -- hint Electron apps (VS Code etc.) to use Wayland
hl.env("XCURSOR_SIZE", "24")
 
-- General look: black, minimal
hl.config({
  general = {
    gaps_in     = 4,
    gaps_out    = 8,
    border_size = 1,
    layout      = "dwindle",
  },
 
  decoration = {
    rounding = 0,
  },
 
  input = {
    kb_layout    = "de",   -- change to "us" or "de,us" if needed
    follow_mouse = 1,
  },
 
  misc = {
    disable_hyprland_logo = true,
  },
})
hl.window_rule({ match = { class = "^([Aa]nki)$" },     workspace = "1 silent" })
hl.window_rule({ match = { class = "^([Cc]ode)$" },     workspace = "2 silent" })

-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("waypaper --restore")   -- start waypaper on login
  hl.exec_cmd("zen-beta")
  hl.exec_cmd("anki")
  hl.exec_cmd("code")
  --hl.exec_cmd("dms run")
end)
  
  -- hl.exec_cmd("code")   -- uncomment to always have VS Code open on login
 
-- Keybinds live in their own file
require("keybinds")