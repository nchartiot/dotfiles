-- Extra autostart processes.

hl.on("hyprland.start", function()
  -- Load hyprpm plugins (HyprCapture)
  hl.exec_cmd("hyprpm reload -n")

  -- ───────────────────────────────────────────────
  -- System daemons
  -- ───────────────────────────────────────────────
  hl.exec_cmd("uwsm app -- hypridle")
  hl.exec_cmd("uwsm app -- swaync")
  -- hl.exec_cmd("uwsm app -- fcitx5")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

  -- ───────────────────────────────────────────────
  -- UI / shell
  -- ───────────────────────────────────────────────
  hl.exec_cmd("noctalia")
  hl.exec_cmd("vicinae server")

  -- ───────────────────────────────────────────────
  -- Lock screen
  -- ───────────────────────────────────────────────
  hl.exec_cmd("hyprlock --immediate-render --grace 0")
end)
