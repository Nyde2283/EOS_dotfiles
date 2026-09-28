-- -------------------------------------------------------------------------- --
--                               CONFIG IMPORTS                               --
-- -------------------------------------------------------------------------- --

require("config.autostart")
require("config.environment")
require("config.input")
require("config.keybindings")
require("config.layouts")
require("config.look_and_feel")
require("config.monitors")
require("config.windowrules")

-- -------------------------------------------------------------------------- --
--                                 OTHER STUFF                                --
-- -------------------------------------------------------------------------- --

hl.config({
    group = {
        col = {
            border_active = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            border_inactive = "rgba(595959aa)",
            border_locked_active = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            border_locked_inactive = "rgba(595959aa)",
        },

        groupbar = {
            indicator_height = 5,
            render_titles = false,
            scrolling = false,
            rounding = 5,
            rounding_power = 3,
            round_only_edges = false,
            gaps_in = 15,
            gaps_out = 5,

            col = {
                active = "rgba(33ccffff)",
                inactive = "rgba(33ccff88)",
                locked_active = "rgba(ff2222ff)",
                locked_inactive = "rgba(aa5959aa)",
            },
        },
    },

    misc = {
        force_default_wallpaper = 2,
        disable_hyprland_logo = false,
        middle_click_paste = false,
        on_focus_under_fullscreen = 2,
        anr_missed_pings = 2,
        mouse_move_enables_dpms = true,
        focus_on_activate = true,
    },
})



