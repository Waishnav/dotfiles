-- See https://wiki.hyprland.org/Configuring/Monitors/
-- List current monitors and resolutions possible: hyprctl monitors
-- Format: monitor = [port], resolution, position, scale

-- External monitor (top, centered), Laptop (bottom, centered below)

hl.monitor({
    output = "HDMI-A-1",
    mode = "2560x1440@100",
    position = "0x0",
    scale = "1",
})

hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@120",
    position = "320x1440",
    scale = "1",
})

-- Good compromise for 27" or 32" 4K monitors (but fractional!)
-- env = GDK_SCALE,1.75
-- monitor=,preferred,auto,1.6

-- Straight 1x setup for low-resolution displays like 1080p or 1440p
-- env = GDK_SCALE,1
-- monitor=,preferred,auto,1

-- Example for Framework 13 w/ 6K XDR Apple display
-- monitor = DP-5, 6016x3384@60, auto, 2
-- monitor = eDP-1, 2880x1920@120, auto, 2
