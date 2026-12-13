-- Extra autostart processes.
-- Lock screen, idle, notifications and the polkit agent are all handled by Noctalia v5.

hl.on("hyprland.start", function()
  -- Load hyprpm plugins (HyprCapture) where hyprpm is available
  hl.exec_cmd("command -v hyprpm >/dev/null && hyprpm reload -n")

  -- hl.exec_cmd("uwsm app -- fcitx5")

  -- ───────────────────────────────────────────────
  -- UI / shell
  -- ───────────────────────────────────────────────
  hl.exec_cmd("noctalia")
  hl.exec_cmd("vicinae server")
end)
