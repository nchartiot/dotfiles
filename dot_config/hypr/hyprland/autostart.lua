-- Extra autostart processes.
-- Lock screen, idle, notifications and the polkit agent are all handled by Noctalia v5.

hl.on("hyprland.start", function()
  -- Load hyprpm plugins (HyprCapture) where hyprpm is available
  hl.exec_cmd("command -v hyprpm >/dev/null && hyprpm reload -n")

  -- hl.exec_cmd("uwsm app -- fcitx5")

  -- ───────────────────────────────────────────────
  -- UI / shell
  -- ───────────────────────────────────────────────
  -- System LC_TIME is es_ES; keep Noctalia dates in US English (formats are 24h)
  hl.exec_cmd("env LC_TIME=en_US.UTF-8 noctalia")
  hl.exec_cmd("vicinae server")
end)
