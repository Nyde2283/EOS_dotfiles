-- Ignore maximize requests from apps. You'll probably like this.
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
hl.window_rule({ match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = 0, pin = 0 }, no_focus = true })

hl.window_rule({
    name = "Transparent inactive terminal",
    match = { class = "^(kitty)$" },
    opacity = "1 0.8"
})

hl.window_rule({
    name = "Float and center by class",
    match = { initial_class = "^(imv|io\\.ente\\.auth|xdg-desktop-portal-gtk)$" },
    float = true,
    center = true
})

hl.window_rule({
    name = "Float, center and size by title",
    match = { initial_title = "(xdg-desktop-portal|satty|Discord\\sPopout|Create\\sNew\\sCalendar|Write:.*|Calendar\\sReminders|Edit\\sCalendar|An\\serror\\shas\\soccured|Steam\\sSettings)$" },
    float = true,
    center = true,
    size = { 900, 600 }
})

hl.window_rule({
    name = "noctalia",
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = { 1080, 920 },
})

hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

hl.layer_rule({
    name = "no-screenshot-border",
    match = { namespace = "selection" },
    no_anim = true,
})
