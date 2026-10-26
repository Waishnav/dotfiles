-- Control your input devices
-- See https://wiki.hypr.land/Configuring/Variables/#input

hl.window_rule({
    match = {
        class = "(Alacritty|kitty)",
    },
    scroll_touchpad = 1.5,
})

hl.window_rule({
    match = {
        class = "com.mitchellh.ghostty",
    },
    scroll_touchpad = 0.2,
})

hl.config({
    input = {
        -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
        -- kb_layout = us,dk,eu
        kb_layout = "us",
        kb_options = "compose:caps", -- ,grp:alts_toggle
        -- Change speed of keyboard repeat
        repeat_rate = 40,
        repeat_delay = 600,
        -- Start with numlock on by default
        numlock_by_default = true,
        -- Increase sensitivity for mouse/trackpad (default: 0)
        sensitivity = 0.45,
        touchpad = {
            -- Use natural (inverse) scrolling
            natural_scroll = true,
            -- Use two-finger clicks for right-click instead of lower-right corner
            -- clickfinger_behavior = true
            -- Control the speed of your scrolling
            scroll_factor = 0.4,
            -- Enable the touchpad while typing
            -- disable_while_typing = false,
            -- Left-click-and-drag with three fingers
            -- drag_3fg = 1
        },
    },
    -- Scroll nicely in the terminal
    -- Touchpad gestures are handled by libinput-gestures.
})
