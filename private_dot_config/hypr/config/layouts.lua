hl.config({
    dwindle = {
        preserve_split = true,
        special_scale_factor = 0.95,
    },

    master = {
        allow_small_split = true,
        special_scale_factor = 0.95,
        mfact = 0.7,
        new_on_active = "after",
    },

    scrolling = {
        column_width = 0.667,
        focus_fit_method = 1,
        direction = "right",
        follow_min_visible = 0.1,
    },
})
