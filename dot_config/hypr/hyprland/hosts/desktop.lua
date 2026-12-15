-- Desktop: 1440p 120 Hz monitor on HDMI-A-2, NVIDIA RTX 5080, gaming.

local PRIMARY_MONITOR = "HDMI-A-2"

hl.monitor({
  output   = PRIMARY_MONITOR,
  mode     = "2560x1440@120",
  position = "auto",
  scale    = "auto",
})
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
  input = {
    accel_profile = "flat", -- raw mouse input
  },
  misc = {
    vrr = 3, -- VRR for fullscreen games only
  },
  render = {
    direct_scanout = 2,
    -- non_shader_cm = 0, -- try this if games black-screen when direct scanout toggles
  },
})

-- If you hit NVIDIA issues, these go in ~/.config/uwsm/env instead:
-- GBM_BACKEND=nvidia-drm  __GLX_VENDOR_LIBRARY_NAME=nvidia  LIBVA_DRIVER_NAME=nvidia

-- ───────────────────────────────────────────────
-- Gaming: games open fullscreen on workspace 3
-- ───────────────────────────────────────────────
local gamingApps = "^(steam_app.*|gamescope)$"
local gamingWorkspace = 3

hl.workspace_rule({ workspace = 1, monitor = PRIMARY_MONITOR, default = true }) -- boot on workspace 1
hl.workspace_rule({ workspace = gamingWorkspace, monitor = PRIMARY_MONITOR })

hl.window_rule({ match = { content = "game" }, workspace = gamingWorkspace })
hl.window_rule({ match = { xdg_tag = "^(.*game.*)$" }, workspace = gamingWorkspace, fullscreen_state = 2, content = "game", sync_fullscreen = true })
hl.window_rule({ match = { class = gamingApps }, workspace = gamingWorkspace })
hl.window_rule({ match = { class = "^(steam)$", title = "^(Friends List)$" }, float = true })
hl.window_rule({ match = { class = "^(steam)$", title = "^(Steam Settings)$" }, float = true, center = true })
hl.window_rule({ match = { class = "^(steam)$", title = "^(Launching\\.{3})$" }, float = true, center = true, workspace = gamingWorkspace })
hl.window_rule({
  match = {
    class         = gamingApps,
    title         = "^(.+)$",
    initial_title = "negative:^(.*\\\\home\\\\.*)$",
  },
  content          = "game",
  decorate         = false,
  fullscreen_state = 2,
  size             = { "monitor_w", "monitor_h" },
  sync_fullscreen  = true,
})
hl.window_rule({
  match = {
    class         = "^(steam_app.*)$",
    initial_title = "^$",
  },
  center           = true,
  float            = true,
  fullscreen       = false,
  fullscreen_state = 0,
  workspace        = gamingWorkspace,
})
hl.window_rule({ match = { class = "^(.*\\.exe)$", float = true }, monitor = PRIMARY_MONITOR, center = true, fullscreen_state = 0 })
hl.window_rule({ match = { class = "^(.*[Ll]auncher.*)$" }, float = true, monitor = PRIMARY_MONITOR })
