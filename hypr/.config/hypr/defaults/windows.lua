-- See https://wiki.hyprland.org/Configuring/Window-Rules/ for more
-- Hyprland 0.53+ syntax

hl.window_rule({
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

-- Just dash of opacity by default
hl.window_rule({
    match = {
        class = ".*",
    },
    opacity = "0.97 0.9",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    match = {
        class = "^$",
        title = "^$",
        xwayland = 1,
        float = 1,
        fullscreen = 0,
        pin = 0,
    },
    no_focus = true,
})

-- App-specific tweaks
-- App-specific tweaks
hl.window_rule({
    match = {
        class = "^(1[p|P]assword)$",
    },
    no_screen_share = true,
    tag = "+floating-window",
})

hl.window_rule({
    match = {
        class = "^(Bitwarden)$",
    },
    no_screen_share = true,
    tag = "+floating-window",
})

-- Browser types
hl.window_rule({
    match = {
        class = "((google-)?[cC]hrom(e|ium)|[bB]rave-browser|[mM]icrosoft-edge|Vivaldi-stable|helium)",
    },
    tag = "+chromium-based-browser",
})

hl.window_rule({
    match = {
        class = "([fF]irefox|zen|librewolf)",
    },
    tag = "+firefox-based-browser",
})

-- Force chromium-based browsers into a tile to deal with --app bug
hl.window_rule({
    match = {
        tag = "chromium-based-browser",
    },
    float = false,
})

-- Only a subtle opacity change, but not for video sites
hl.window_rule({
    match = {
        tag = "chromium-based-browser",
    },
    opacity = "1 0.97",
})

hl.window_rule({
    match = {
        tag = "firefox-based-browser",
    },
    opacity = "1 0.97",
})

-- Some video sites should never have opacity applied to them
hl.window_rule({
    match = {
        initial_title = "((?i)(?:[a-z0-9-]+\\.)*youtube\\.com_/|app\\.zoom\\.us_/wc/home)",
    },
    opacity = "1.0 1.0",
})

-- Remove 1px border around hyprshot screenshots
hl.layer_rule({
    match = { namespace = "match:namespace selection" },
    no_anim = true,
})

-- Fix splash screen showing in weird places and prevent annoying focus takeovers
hl.window_rule({
    match = {
        class = "^(jetbrains-.*)$",
        title = "^(splash)$",
        float = 1,
    },
    tag = "+jetbrains-splash",
})

hl.window_rule({
    match = {
        tag = "jetbrains-splash",
    },
    center = true,
    no_focus = true,
    border_size = 0,
})

-- Center popups/find windows
hl.window_rule({
    match = {
        class = "^(jetbrains-.*)",
        title = "^()$",
        float = 1,
    },
    tag = "+jetbrains",
})

hl.window_rule({
    match = {
        tag = "jetbrains",
    },
    center = true,
})

-- Enabling this makes it possible to provide input in popup dialogs (search window, new file, etc.)
hl.window_rule({
    match = {
        tag = "jetbrains",
    },
    stay_focused = true,
    border_size = 0,
})

-- For some reason tag:jetbrains does not work for size rule
hl.window_rule({
    match = {
        class = "^(jetbrains-.*)",
        title = "^()$",
        float = 1,
    },
    min_size = "(monitor_w*0.5) (monitor_h*0.5)",
})

-- Disable window flicker when autocomplete or tooltips appear
hl.window_rule({
    match = {
        class = "^(jetbrains-.*)$",
        title = "^(win.*)$",
        float = 1,
    },
    no_initial_focus = true,
})

-- Disable mouse focus
hl.window_rule({
    match = {
        class = "^(jetbrains-.*)$",
    },
    no_follow_mouse = true,
})

-- Float LocalSend and fzf file picker
hl.window_rule({
    match = {
        class = "(Share|localsend)",
    },
    float = true,
    center = true,
})

-- Picture-in-picture overlays
hl.window_rule({
    match = {
        title = "(Picture.?in.?[Pp]icture)",
    },
    tag = "+pip",
})

hl.window_rule({
    match = {
        tag = "pip",
    },
    float = true,
    pin = true,
    size = "600 338",
    keep_aspect_ratio = true,
    border_size = 0,
    opacity = "1 1",
    move = "(monitor_w-window_w-40) (monitor_h*0.04)",
})

hl.window_rule({
    match = {
        class = "qemu",
    },
    opacity = "1 1",
})

hl.window_rule({
    match = {
        class = "com.libretro.RetroArch",
    },
    fullscreen = true,
    opacity = "1 1",
    idle_inhibit = "fullscreen",
})

-- Float Steam
hl.window_rule({
    match = {
        class = "steam",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "steam",
        title = "Steam",
    },
    center = true,
})

hl.window_rule({
    match = {
        class = "steam",
    },
    opacity = "1 1",
})

hl.window_rule({
    match = {
        class = "steam",
        title = "Steam",
    },
    size = "1100 700",
})

hl.window_rule({
    match = {
        class = "steam",
        title = "Friends List",
    },
    size = "460 800",
})

hl.window_rule({
    match = {
        class = "steam",
    },
    idle_inhibit = "fullscreen",
})

-- Floating windows
hl.window_rule({
    match = {
        tag = "floating-window",
    },
    float = true,
    center = true,
    size = "875 600",
})

hl.window_rule({
    match = {
        class = "(org.omarchy.bluetui|org.omarchy.impala|org.omarchy.wiremix|org.omarchy.btop|org.omarchy.terminal|org.omarchy.bash|org.gnome.NautilusPreviewer|org.gnome.Evince|com.gabm.satty|Omarchy|About|TUI.float|imv|mpv)",
    },
    tag = "+floating-window",
})

hl.window_rule({
    match = {
        class = "(xdg-desktop-portal-gtk|sublime_text|DesktopEditors|org.gnome.Nautilus)",
        title = "^(Open.*Files?|Open [F|f]older.*|Save.*Files?|Save.*As|Save|All Files|.*wants to [open|save].*|[C|c]hoose.*)",
    },
    tag = "+floating-window",
})

hl.window_rule({
    match = {
        class = "org.gnome.Calculator",
    },
    float = true,
})

-- Fullscreen screensaver
hl.window_rule({
    match = {
        class = "org.omarchy.screensaver",
    },
    fullscreen = true,
    float = true,
})

-- No transparency on media windows
hl.window_rule({
    match = {
        class = "^(zoom|vlc|mpv|org.kde.kdenlive|com.obsproject.Studio|com.github.PintaProject.Pinta|imv|org.gnome.NautilusPreviewer)$",
    },
    opacity = "1 1",
})

-- Popped window rounding
hl.window_rule({
    match = {
        tag = "pop",
    },
    rounding = 8,
})

-- Prevent idle while open
hl.window_rule({
    match = {
        tag = "noidle",
    },
    idle_inhibit = "always",
})

-- Define terminal tag to style them uniformly
hl.window_rule({
    match = {
        class = "(Alacritty|kitty|com.mitchellh.ghostty)",
    },
    tag = "+terminal",
})

-- Application-specific animation
hl.layer_rule({
    match = { namespace = "match:namespace walker" },
    no_anim = true,
})

-- Webcam overlay for screen recording
hl.window_rule({
    match = {
        title = "WebcamOverlay",
    },
    float = true,
    pin = true,
    no_initial_focus = true,
    no_dim = true,
    move = "(monitor_w-window_w-40) (monitor_h-window_h-40)",
})
