local launcher = "tofi-drun -c ~/.config/tofi/conf --drun-launch=true"
local emoji_picker = "~/.config/.assets/scripts/tofimoji"
local clipper = "~/.config/.assets/scripts/clipper"
local safe_clipper = "cliphist list | tofi -c ~/.config/tofi/conf | cliphist decode | wl-copy"
local screenshot_cmd = "grimblast --notify --freeze copysave area"
local spawn_kb_layout = "[size 1143 390] imv ~/.config/.assets/clavier-linux-fr-oss.png"
local terminal = "kitty"
local file_manager = "nautilus --new-window"
local browser = "zen-browser"
local code_editor = "code"
local task_manager = "[float; size 1557 833] missioncenter"
local open_hyprland_config = code_editor .. " ~/.config/hypr"
local open_global_config = code_editor .. " ~/.config/"
local noctalia_ipc_call = "noctalia msg "

-- ------------------------------- OPEN TOOLS ------------------------------- --

hl.bind("SUPER + SPACE", hl.dsp.exec_cmd(launcher))
hl.bind("SUPER + code:59", hl.dsp.exec_cmd(emoji_picker))
-- hl.bind("SUPER + V", hl.dsp.exec_cmd(clipper))
hl.bind("SUPER + SHIFT + V", hl.dsp.exec_cmd(safe_clipper))
hl.bind("Print", hl.dsp.exec_cmd(screenshot_cmd))
hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprpicker | wl-copy"))
hl.bind("SUPER + K", hl.dsp.exec_cmd(spawn_kb_layout))


-- -------------------------------- OPEN APPS ------------------------------- --

hl.bind("SUPER + A", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + E", hl.dsp.exec_cmd(file_manager))
hl.bind("SUPER + W", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + C", hl.dsp.exec_cmd(code_editor))
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd(task_manager))
hl.bind("SUPER + I", hl.dsp.exec_cmd(open_global_config))
hl.bind("SUPER + CTRL + I", hl.dsp.exec_cmd(open_hyprland_config))
hl.bind("SUPER + D", hl.dsp.exec_cmd("vesktop"))
hl.bind("SUPER + CTRL + S", hl.dsp.exec_cmd("spotify"))


-- -------------------------------- PYPRLAND -------------------------------- --

hl.bind("SUPER + TAB", hl.dsp.exec_cmd("pypr-client toggle term"))
hl.bind("SUPER + CTRL + V", hl.dsp.exec_cmd("pypr-client toggle volume"))
hl.bind("SUPER + code:86", hl.dsp.exec_cmd("pypr-client zoom ++1"))
hl.bind("SUPER + code:82", hl.dsp.exec_cmd("pypr-client zoom --1"))
hl.bind("SUPER + code:90", hl.dsp.exec_cmd("pypr-client zoom 1"))


-- -------------------------------- NOCTALIA -------------------------------- --

hl.bind("ALT + Tab", hl.dsp.exec_cmd(noctalia_ipc_call .. "window-switcher"))
hl.bind("SUPER + B", hl.dsp.exec_cmd(noctalia_ipc_call .. "bar-toggle"))
hl.bind("Super_L", hl.dsp.exec_cmd(noctalia_ipc_call .. "panel-toggle control-center"), { release = true })
hl.bind("SUPER + L", hl.dsp.exec_cmd(noctalia_ipc_call .. "session lock"))
hl.bind("SUPER + Escape", hl.dsp.exec_cmd(noctalia_ipc_call .. "panel-toggle session"))
hl.bind("SUPER + V", hl.dsp.exec_cmd(noctalia_ipc_call .. "panel-toggle clipboard"))
hl.bind("SUPER + Print", hl.dsp.exec_cmd(noctalia_ipc_call .. "plugin alexander/screen-toolkit:service all toggle"))


-- --------------------------- WINDOW MANIPULATION -------------------------- --

hl.bind("SUPER + Q", hl.dsp.window.close({ window = "activewindow"}))
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.kill({ window = "activewindow"}))
hl.bind("SUPER + X", hl.dsp.window.float({ window = "activewindow"}))
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + CTRL + J", hl.dsp.layout("swapsplit"))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ window = "activewindow"}))

-- Groups

hl.bind("SUPER + G", hl.dsp.submap("group"))
hl.define_submap("group", function ()
    hl.bind("SUPER + G", hl.dsp.submap("reset"))
    hl.bind("Escape", hl.dsp.submap("reset"))

    hl.bind("G", hl.dsp.group.toggle({ window = "activewindow"}))

    -- Focus

    hl.bind("SUPER + left", hl.dsp.focus({ direction = "l" }))
    hl.bind("SUPER + right", hl.dsp.focus({ direction = "r" }))
    hl.bind("SUPER + up", hl.dsp.focus({ direction = "u" }))
    hl.bind("SUPER + down", hl.dsp.focus({ direction = "d" }))

    -- Moves

    hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })

    hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
    hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
    hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
    hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

    -- Moves into_group

    hl.bind("SUPER + CTRL + left", hl.dsp.window.move({ into_group = "l" }))
    hl.bind("SUPER + CTRL + right", hl.dsp.window.move({ into_group = "r" }))
    hl.bind("SUPER + CTRL + up", hl.dsp.window.move({ into_group = "u" }))
    hl.bind("SUPER + CTRL + down", hl.dsp.window.move({ into_group = "d" }))
end)

hl.bind("SUPER + CTRL + G", hl.dsp.group.lock_active({ window = "activewindow"}))
hl.bind("SUPER + exclam", hl.dsp.group.next({ window = "activewindow"}))
hl.bind("SUPER + SHIFT + exclam", hl.dsp.group.prev({ window = "activewindow"}))

-- Focus

hl.bind("SUPER + left", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "r" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "d" }))

-- Moves

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

-- Moves between workspaces

hl.bind("SUPER + CTRL + SHIFT + left", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind("SUPER + CTRL + SHIFT + right", hl.dsp.window.move({ workspace = "r+1" }))

hl.bind("SUPER + SHIFT + code:10", hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + code:11", hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + code:12", hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + code:13", hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + code:14", hl.dsp.window.move({ workspace = 5 }))
hl.bind("SUPER + SHIFT + code:15", hl.dsp.window.move({ workspace = 6 }))
hl.bind("SUPER + SHIFT + code:16", hl.dsp.window.move({ workspace = 7 }))
hl.bind("SUPER + SHIFT + code:17", hl.dsp.window.move({ workspace = 8 }))
hl.bind("SUPER + SHIFT + code:18", hl.dsp.window.move({ workspace = 9 }))
hl.bind("SUPER + SHIFT + code:19", hl.dsp.window.move({ workspace = 10 }))

-- Resize

hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + ALT_L", hl.dsp.window.resize(), { mouse = true })

hl.bind("SUPER + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function ()
    hl.bind("left", hl.dsp.window.resize({ x = -50, y = 0, relative = true}), { repeating = true })
    hl.bind("right", hl.dsp.window.resize({ x = 50, y = 0, relative = true}), { repeating = true })
    hl.bind("up", hl.dsp.window.resize({ x = 0, y = -50, relative = true}), { repeating = true })
    hl.bind("down", hl.dsp.window.resize({ x = 0, y = 50, relative = true}), { repeating = true })

    hl.bind("Escape", hl.dsp.submap("reset"))
    hl.bind("SUPER + R", hl.dsp.submap("reset"))
end)


-- -------------------------- WORSPACE MANIPULATION ------------------------- --

-- Moves between monitors

hl.bind("SUPER + ALT + left", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind("SUPER + ALT + right", hl.dsp.workspace.move({ monitor = "r" }))
hl.bind("SUPER + ALT + up", hl.dsp.workspace.move({ monitor = "u" }))
hl.bind("SUPER + ALT + down", hl.dsp.workspace.move({ monitor = "d" }))

-- Focus

hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "r-1" }))
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "r+1" }))

hl.bind("SUPER + CTRL + right", hl.dsp.focus({ workspace = "r+1"}))
hl.bind("SUPER + CTRL + left", hl.dsp.focus({ workspace = "r-1"}))

hl.bind("SUPER + code:10", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + code:11", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + code:12", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + code:13", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + code:14", hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + code:15", hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + code:16", hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + code:17", hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + code:18", hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + code:19", hl.dsp.focus({ workspace = 10 }))

-- Special workspaces

hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))


-- -------------------------- HARDWARE INTERACTION -------------------------- --

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 2 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true, submap_universal = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true, submap_universal = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, submap_universal = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, submap_universal = true })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -n2 set 5%+"), { locked = true, repeating = true, submap_universal = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -n2 set 5%-"), { locked = true, repeating = true, submap_universal = true })

-- Player controls
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, submap_universal = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"), { locked = true, submap_universal = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, submap_universal = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, submap_universal = true })
hl.bind("SUPER + XF86AudioNext", hl.dsp.exec_cmd("playerctl position 5+"), { locked = true, submap_universal = true, repeating = true })
hl.bind("SUPER + XF86AudioPrev", hl.dsp.exec_cmd("playerctl position 5-"), { locked = true, submap_universal = true, repeating = true })


-- --------------------------------- OTHERS --------------------------------- --

hl.bind("SUPER + M", hl.dsp.exec_cmd("uwsm stop"))
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("[size 1074 790] imv ~/.config/.assets/derapage.jpg"))
