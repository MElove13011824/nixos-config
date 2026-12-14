-- ~/.config/hypr/keybinds.lua
-- Vim-style keybinds

local mainMod  = "SUPER"
local terminal = "kitty"
local menu     = "rofi -show drun"
local floatWin = { float = true, size = { 900, 600 }, center = true }
-- Apps
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))   -- spawn terminal
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd(menu))       -- launcher (rofi)

-- Windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())            -- kill window
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + V", hl.dsp.window.float())            -- toggle floating

-- Focus: SUPER + h/j/k/l
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Move windows: SUPER + SHIFT + h/j/k/l
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Workspaces: SUPER + 1..9 to switch, SUPER + SHIFT + 1..9 to move window
for i = 1, 9 do
  local key = tostring(i)
  hl.bind(mainMod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
  hl.bind(mainMod .. " + CTRL + " .. key,    hl.dsp.window.move({ workspace = i, follow = false}))
end

-- Media keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 5%+"),                          { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"),                          { locked = true, repeating = true })

hl.bind(mainMod .. "+ W", hl.dsp.exec_cmd("waypaper"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("zen-beta"))


hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("nm-connection-editor", floatWin))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("overskride", floatWin))

hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("pkill wlogout || wlogout", floatWin))