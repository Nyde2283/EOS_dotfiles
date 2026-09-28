hl.config({
    input = {
        kb_layout = "fr",
        kb_variant = "oss",
        numlock_by_default = true,
        sensitivity = 0.35,
        accel_profile = "flat",
        focus_on_close = 1,

        touchpad = {
            scroll_factor = 0.5,
            drag_lock = 1,
        },
    },

    gestures = {
        workspace_swipe_invert = false,
        workspace_swipe_forever = true,
        workspace_swipe_direction_lock = false,
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up", action = "special", workspace_name = "magic" })
hl.gesture({ fingers = 4, direction = "swipe", action = "resize" })

hl.device({
    name = "ftcs0038:00-2808:0106-touchpad",
    accel_profile = "adaptative",
})
