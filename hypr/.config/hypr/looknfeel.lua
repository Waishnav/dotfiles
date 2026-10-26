-- Change the default Omarchy look'n'feel

-- https://wiki.hypr.land/Configuring/Variables/#cursor

hl.config({
    cursor = {
        hide_on_key_press = false, -- Don't hide cursor when typing
    },
    -- https://wiki.hyprland.org/Configuring/Variables/#general
    general = {
        -- No gaps between windows or borders
        -- gaps_in = 0
        -- gaps_out = 0
        -- border_size = 0
        -- Use master layout instead of dwindle
        -- layout = master
    },
    -- https://wiki.hyprland.org/Configuring/Variables/#decoration
    decoration = {
        -- Use round window corners
        -- rounding = 8
    },
    -- https://wiki.hypr.land/Configuring/Dwindle-Layout/
    dwindle = {
        -- Avoid overly wide single-window layouts on wide screens
        -- single_window_aspect_ratio = 1 1
    },
    -- https://wiki.hypr.land/Configuring/Variables/#group
    group = {
        col = {
            border_active = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            border_inactive = "rgba(595959aa)",
        },
        groupbar = {
            font_size = 12,
            font_family = "monospace",
            font_weight_active = "ultraheavy",
            font_weight_inactive = "normal",
            indicator_height = 0,
            indicator_gap = 5,
            height = 22,
            gaps_in = 5,
            gaps_out = 0,
            text_color = "rgb(ffffff)",
            text_color_inactive = "rgba(ffffff90)",
            col = {
                active = "rgba(00000040)",
                inactive = "rgba(00000020)",
            },
        },
    },
})
