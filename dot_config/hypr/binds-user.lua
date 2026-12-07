-- User keybinds. Loaded from hyprland.lua via require("binds-user").

local mainMod = "SUPER"

-- ---------- Apps ----------
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("rofi -show window"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus --new-window ~"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("kitty --class wifi -e nmtui"))

-- ---------- Scratchpad ----------
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("scratch"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:scratch" }))
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd("kitty --class scratchpad"))
-- Move the focused window out of the scratchpad to the current workspace
-- Move the focused window out of the scratchpad, then focus it
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.move({ workspace = \"+0\" })'"))

-- ---------- Window management ----------
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + V", hl.dsp.window.float())
hl.bind(mainMod .. " + M", hl.dsp.exit())

-- ---------- Focus ----------
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- ---------- Workspaces 1-9 ----------
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- ---------- Window resize (arrow keys) ----------
-- Super+Ctrl+arrows: grow or shrink the focused window
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = -40, y = 0, relative = true })'"))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 40, y = 0, relative = true })'"))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 0, y = -40, relative = true })'"))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 0, y = 40, relative = true })'"))

-- ---------- Window size presets ----------
-- Super+Alt+1..4: set the focused window to a preset size, centered
hl.bind(mainMod .. " + ALT + 1", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 800, y = 500 })'"))
hl.bind(mainMod .. " + ALT + 2", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 1100, y = 700 })'"))
hl.bind(mainMod .. " + ALT + 3", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.resize({ x = 1400, y = 850 })'"))
hl.bind(mainMod .. " + ALT + 4", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.center()'"))

-- ---------- Window swap and move (arrow keys) ----------
-- Super+Shift+arrows: swap the focused window with its neighbor
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.swap({ direction = \"left\" })'"))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.swap({ direction = \"right\" })'"))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.swap({ direction = \"up\" })'"))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.exec_cmd("hyprctl dispatch 'hl.dsp.window.swap({ direction = \"down\" })'"))
-- ---------- Volume and brightness ----------
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))

-- Wallpaper picker (rofi grid)
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/wallpaper"))
-- Random wallpaper
hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/wallpaper random"))

-- ---------- Lock ----------
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))