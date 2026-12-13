-- Extras kept from the old CachyOS default config: only keys that the main
-- bindings.lua does not use. Remove anything here you don't want.

local noct = "noctalia msg "
local launch = "uwsm app -- "

-- Windows
hl.bind("SUPER + Escape",      hl.dsp.exec_cmd("hyprctl kill"), { description = "Click a window to kill it" })
hl.bind("SUPER + ALT + Space", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind("SUPER + D",           hl.dsp.window.fullscreen({ mode = 1 }), { description = "Maximize (keep gaps/bar)" })

-- Workspace 10 (bindings.lua covers 1-9)
hl.bind("SUPER + 0",         hl.dsp.focus({ workspace = 10 }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Workspace navigation
hl.bind("SUPER + CONTROL + Right", hl.dsp.focus({ workspace = "m+1" }),    { description = "Next workspace" })
hl.bind("SUPER + CONTROL + Left",  hl.dsp.focus({ workspace = "m-1" }),    { description = "Previous workspace" })
hl.bind("SUPER + CONTROL + Down",  hl.dsp.focus({ workspace = "emptym" }), { description = "First empty workspace" })
hl.bind("SUPER + mouse_down",      hl.dsp.focus({ workspace = "m-1" }))
hl.bind("SUPER + mouse_up",        hl.dsp.focus({ workspace = "m+1" }))
hl.bind("SUPER + CONTROL + SHIFT + Right", hl.dsp.window.move({ workspace = "m+1" }), { description = "Move window to next workspace" })
hl.bind("SUPER + CONTROL + SHIFT + Left",  hl.dsp.window.move({ workspace = "m-1" }), { description = "Move window to previous workspace" })

-- Scratchpad (special workspace)
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special" }), { description = "Send window to scratchpad" })
hl.bind("SUPER + S",         hl.dsp.workspace.toggle_special(),            { description = "Toggle scratchpad" })

-- Zoom with keypad -/+
local function zoom(step)
  local z = hl.get_config("cursor:zoom_factor") + step
  hl.config({ cursor = { zoom_factor = math.max(1.0, math.min(3.0, z)) } })
end
hl.bind("SUPER + code:82", function() zoom(-0.3) end, { repeating = true, description = "Zoom out" })
hl.bind("SUPER + code:86", function() zoom(0.3) end,  { repeating = true, description = "Zoom in" })

-- Apps
hl.bind("SUPER + W",      hl.dsp.exec_cmd(launch .. "zen-browser"), { description = "Browser" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd(launch .. "gnome-calculator"), { description = "Calculator" })

-- Noctalia panels
hl.bind("SUPER + Z",         hl.dsp.exec_cmd(noct .. "settings-toggle"),                          { description = "Noctalia settings" })
hl.bind("SUPER + X",         hl.dsp.exec_cmd(noct .. "panel-toggle control-center"),              { description = "Control center" })
hl.bind("SUPER + A",         hl.dsp.exec_cmd(noct .. "panel-toggle control-center notifications"), { description = "Notifications" })
hl.bind("SUPER + ALT + C",   hl.dsp.exec_cmd(noct .. "panel-toggle session"),                     { description = "Session menu" })
hl.bind("SUPER + period",    hl.dsp.exec_cmd(noct .. "panel-toggle launcher /emo"),               { description = "Emoji (Noctalia)" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd(noct .. "panel-toggle wallpaper"),                   { description = "Wallpaper picker" })
hl.bind("SUPER + Print",     hl.dsp.exec_cmd(noct .. "screenshot-fullscreen"),                    { description = "Screenshot full screen" })
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a -n"),                                 { description = "Color picker" })
