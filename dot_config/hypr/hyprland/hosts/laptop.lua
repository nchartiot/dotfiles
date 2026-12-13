-- Laptop: 2880x1920 HiDPI panel, brightness keys, lid switch.

hl.env("GDK_SCALE", "2")

hl.monitor({
  output = "",
  mode = "2880x1920@120",
  position = "auto",
  scale = "auto",
})

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"),
  { locked = true, repeating = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"),
  { locked = true, repeating = true, description = "Brightness down" })
hl.bind("ALT + XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 1%+"),
  { locked = true, repeating = true, description = "Brightness up precise" })
hl.bind("ALT + XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 1%-"),
  { locked = true, repeating = true, description = "Brightness down precise" })

-- Lock on lid open/close
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("noctalia msg session lock"), { locked = true })
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("noctalia msg session lock"), { locked = true })

-- Lock right after login (was `hyprlock --immediate-render` in autostart)
hl.on("hyprland.start", function()
  hl.exec_cmd("sleep 2 && noctalia msg session lock")
end)
