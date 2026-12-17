-- ───────────────────────────────────────────────
-- Window rules
-- ───────────────────────────────────────────────
hl.window_rule({
  name = "windowrule-1",
  opacity = "1",
  suppress_event = "maximize",
  match = { class = ".*" },
})

hl.window_rule({
  name = "windowrule-2",
  no_focus = true,
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
})

-- Picture-in-Picture
hl.window_rule({
  name = "windowrule-3",
  float = true,
  pin = true,
  size = { 600, 338 },
  keep_aspect_ratio = true,
  border_size = 0,
  opacity = "1 1",
  move = "((monitor_w*1)-window_w-40) ((monitor_h*0.04))",
  match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
})

-- Zen Browser "Little Zen" popup windows (same class as the main window,
-- but they open with the initial title "Little Zen")
hl.window_rule({
  name = "little-zen",
  float = true,
  match = { class = "^zen$", initial_title = "^Little Zen$" },
})

-- ───────────────────────────────────────────────
-- General appearance
-- ───────────────────────────────────────────────
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 6,
    border_size = 2,

    col = {
      active_border = "rgba(cba6f7ee)",
      inactive_border = "rgba(595959aa)",
    },

    resize_on_border = true,
    allow_tearing = false,
    layout = "dwindle",
  },

  decoration = {
    rounding = 8,

    shadow = {
      enabled = true,
      range = 2,
      render_power = 3,
      color = "rgba(1a1a1aee)",
    },

    blur = {
      enabled = true,
      size = 8,
      passes = 3,
      noise = 0.02,
      contrast = 1.0,
      brightness = 0.8,
      vibrancy = 0.3,
      vibrancy_darkness = 0.2,
    },
  },

  animations = {
    enabled = true,
  },

  dwindle = {
    preserve_split = true,
    force_split = 2,
  },

  master = {
    new_status = "master",
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    focus_on_activate = true,
  },
})

-- ───────────────────────────────────────────────
-- Animation curves
-- ───────────────────────────────────────────────
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/

-- ───────────────────────────────────────────────
-- Animations
-- ───────────────────────────────────────────────
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = false, speed = 0, bezier = "ease" })

-- ───────────────────────────────────────────────
-- Layer rules
-- ───────────────────────────────────────────────
hl.layer_rule({
  name = "vicinae-blur",
  blur = true,
  ignore_alpha = 0.1,
  match = { namespace = "vicinae" },
})

hl.layer_rule({
  name = "vicinae-no-animation",
  no_anim = true,
  match = { namespace = "vicinae" },
})

-- Noctalia v5 layer namespaces
hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.2, -- must stay below the bar's background_opacity (0.4), or blur is skipped
  blur = true,
  blur_popups = true,
})

-- ───────────────────────────────────────────────
-- Floating rules (carried over from the CachyOS config)
-- ───────────────────────────────────────────────
hl.window_rule({ match = { float = true }, persistent_size = true })
hl.window_rule({ match = { class = "^(.*[Cc]alc.*)$" }, float = true, size = { "max(monitor_w, monitor_h)*0.17", "min(monitor_w, monitor_h)*0.43" } })
hl.window_rule({ match = { class = "^(.*swash)$", title = "^(Swash)$" }, float = true, min_size = { "max(monitor_w, monitor_h)*0.35", "min(monitor_w, monitor_h)*0.35" } })
hl.window_rule({ match = { class = "^(dev\\.)?(noctalia\\.Noctalia(\\.Settings)?)$" }, float = true, size = { "monitor_w*0.70", "monitor_h*0.70" } })

local floatMatches = {
  { class = "^(kvantummanager|qt[56]ct|nwg-look)$" },
  { class = "^(org.pulseaudio.pavucontrol|com.saivert.pwvucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },
  { title = "^(Winetricks.*|Protontricks.*)$" },
  { title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress)$" },
  { initial_title = "^(Open File)$" },
  { class = "^([Xx]dg-desktop-portal-gtk)$" },
  { title = "^(File Upload|Choose wallpaper|Library)(.*)$" },
  { class = "^(.*dialog.*)$" },
  { title = "^(.*dialog.*)$" },
  { class = "^(hyprland-share-picker)$" },
}
for _, m in ipairs(floatMatches) do hl.window_rule({ match = m, float = true }) end
