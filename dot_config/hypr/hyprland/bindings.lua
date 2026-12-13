local terminal = "uwsm app -- ghostty"
local browser = "uwsm app -- zen-browser"
local webapp = "uwsm app -- chromium --new-window --ozone-platform=wayland --app"
local noct = "noctalia msg "

-- ───────────────────────────────────────────────
-- Apps & system shortcuts
-- ───────────────────────────────────────────────
hl.bind("SUPER + return", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind("SUPER + L", hl.dsp.exec_cmd(noct .. "session lock"), { description = "Lock" })
-- HyprCapture is loaded by `hyprpm reload` (see autostart.lua) when hyprpm is available;
-- otherwise fall back to Noctalia's region screenshot.
if hl.plugin and hl.plugin.hyprcapture then
  hl.bind("PRINT", hl.plugin.hyprcapture.open_editor, { description = "Screenshot + editor (HyprCapture)" })
else
  hl.bind("PRINT", hl.dsp.exec_cmd(noct .. "screenshot-region"), { description = "Screenshot region" })
end
hl.bind("SUPER + N", hl.dsp.exec_cmd(noct .. "panel-toggle control-center notifications"),
  { description = "Show notifications" })

-- ───────────────────────────────────────────────
-- Menus & pickers
-- ───────────────────────────────────────────────
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("vicinae toggle"), { description = "Launch apps" })
hl.bind("SUPER + C", hl.dsp.exec_cmd("vicinae 'vicinae://launch/clipboard/history?toggle=true'"),
  { description = "Clipboard history" })
hl.bind("SUPER + E", hl.dsp.exec_cmd("vicinae 'vicinae://launch/core/search-emojis?toggle=true'"),
  { description = "Emoji picker" })

-- ───────────────────────────────────────────────
-- Window management
-- ───────────────────────────────────────────────
hl.bind("SUPER + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind("SUPER + F", hl.dsp.window.fullscreen(), { description = "Fullscreen" })
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind("SUPER + P", hl.dsp.window.pseudo(), { description = "Pseudo window" })

-- ───────────────────────────────────────────────
-- Focus & tiling control
-- ───────────────────────────────────────────────
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"), { description = "Toggle split" })
hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }), { description = "Move focus left" })
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }), { description = "Move focus right" })
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }), { description = "Move focus up" })
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }), { description = "Move focus down" })

hl.bind("SUPER + SHIFT + left", hl.dsp.window.swap({ direction = "left" }), { description = "Swap window to the left" })
hl.bind("SUPER + SHIFT + right", hl.dsp.window.swap({ direction = "right" }),
  { description = "Swap window to the right" })
hl.bind("SUPER + SHIFT + up", hl.dsp.window.swap({ direction = "up" }), { description = "Swap window up" })
hl.bind("SUPER + SHIFT + down", hl.dsp.window.swap({ direction = "down" }), { description = "Swap window down" })

-- Cycle windows and raise the newly focused one
hl.bind("ALT + Tab", function()
  hl.dispatch(hl.dsp.window.cycle_next())
  hl.dispatch(hl.dsp.window.bring_to_top())
end, { description = "Cycle to next window" })
hl.bind("ALT + SHIFT + Tab", function()
  hl.dispatch(hl.dsp.window.cycle_next({ next = false }))
  hl.dispatch(hl.dsp.window.bring_to_top())
end, { description = "Cycle to prev window" })

-- ───────────────────────────────────────────────
-- Resize active window (code:20 = minus, code:21 = equal)
-- ───────────────────────────────────────────────
hl.bind("SUPER + code:20", hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
  { repeating = true, description = "Shrink window horizontally" })
hl.bind("SUPER + code:21", hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
  { repeating = true, description = "Expand window horizontally" })
hl.bind("SUPER + SHIFT + code:20", hl.dsp.window.resize({ x = 0, y = -100, relative = true }),
  { repeating = true, description = "Shrink window vertically" })
hl.bind("SUPER + SHIFT + code:21", hl.dsp.window.resize({ x = 0, y = 100, relative = true }),
  { repeating = true, description = "Expand window vertically" })

-- ───────────────────────────────────────────────
-- Mouse controls
-- ───────────────────────────────────────────────
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

-- ───────────────────────────────────────────────
-- Workspaces
-- ───────────────────────────────────────────────
for i = 1, 9 do
  hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind("SUPER + TAB", hl.dsp.focus({ workspace = "previous" }))

-- ───────────────────────────────────────────────
-- Media controls (volume via wpctl, players via Noctalia; no playerctl needed)
-- ───────────────────────────────────────────────
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, description = "Mute" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, description = "Mute microphone" })

hl.bind("ALT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 1%+"),
  { locked = true, repeating = true, description = "Volume up precise" })
hl.bind("ALT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),
  { locked = true, repeating = true, description = "Volume down precise" })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noct .. "media next"), { locked = true, description = "Next track" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noct .. "media toggle"), { locked = true, description = "Pause" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noct .. "media toggle"), { locked = true, description = "Play" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noct .. "media previous"), { locked = true, description = "Previous track" })

-- ───────────────────────────────────────────────
-- Input method switching
-- ───────────────────────────────────────────────
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"), { description = "Switch keyboard layout" })

-- Brightness keys and the lid switch are laptop-only: see hosts/laptop.lua
