-- Hyprland 0.56+: native Lua configuration.
-- Defaults are owned here so Omarchy updates cannot reintroduce legacy syntax.
require("defaults.envs")
require("defaults.looknfeel")
require("defaults.input")
require("defaults.windows")
require("defaults.bindings.media")
require("defaults.bindings.clipboard")
require("defaults.bindings.tiling")
require("defaults.bindings.utilities")
require("theme")

require("monitors")
require("input")
require("bindings")
require("looknfeel")
require("autostart")

hl.config({
    cursor = { no_warps = true, inactive_timeout = 0 },
    -- Allow locking again after a crashed lockscreen.
    misc = { allow_session_lock_restore = true },
})

-- Personal window rules and synchronized workspace pairs.
hl.window_rule({
    match = {
        tag = "terminal",
    },
    opacity = "1 1",
})

hl.window_rule({
    match = {
        class = "org.gnome.Nautilus",
    },
    float = true,
    size = "1200 800",
})

hl.window_rule({
    match = {
        class = "sidebar-tui",
    },
    border_size = 0,
})

hl.workspace_rule({
    workspace = "1",
    monitor = "eDP-1",
    default = true,
    persistent = true,
})

hl.workspace_rule({
    workspace = "2",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "3",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "4",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "5",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "6",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "11",
    monitor = "HDMI-A-1",
    default = true,
    persistent = true,
})

hl.workspace_rule({
    workspace = "12",
    monitor = "HDMI-A-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "13",
    monitor = "HDMI-A-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "14",
    monitor = "HDMI-A-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "15",
    monitor = "HDMI-A-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "16",
    monitor = "HDMI-A-1",
    persistent = true,
})
