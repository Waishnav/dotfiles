-- Application bindings

hl.unbind('SUPER + V')
hl.bind("SUPER + V", hl.dsp.exec_cmd("~/.local/bin/waybar-clipboard"), { description = "Clipboard" })

hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("uwsm-app -- xdg-terminal-exec --dir=\"$(omarchy-cmd-terminal-cwd)\""), { description = "Terminal" })
hl.bind("ALT + T", hl.dsp.exec_cmd("uwsm-app -- alacritty"), { description = "Alacritty" })
hl.bind("SUPER + SHIFT + F", hl.dsp.exec_cmd("uwsm-app -- nautilus --new-window"), { description = "File manager" })
hl.bind("ALT + E", hl.dsp.exec_cmd("uwsm-app -- nautilus --new-window"), { description = "File manager" })
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("omarchy-launch-browser"), { description = "Browser" })
hl.bind("ALT + B", hl.dsp.exec_cmd("uwsm-app -- brave"), { description = "Brave browser" })
hl.bind("SUPER + SHIFT + ALT + B", hl.dsp.exec_cmd("omarchy-launch-browser --private"), { description = "Browser (private)" })
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("omarchy-launch-or-focus spotify"), { description = "Music" })
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("omarchy-launch-editor"), { description = "Editor" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("omarchy-launch-tui lazydocker"), { description = "Docker" })
hl.bind("SUPER + SHIFT + G", hl.dsp.exec_cmd("omarchy-launch-or-focus ^signal$ \"uwsm-app -- signal-desktop\""), { description = "Signal" })
hl.bind("SUPER + SHIFT + O", hl.dsp.exec_cmd("omarchy-launch-or-focus ^obsidian$ \"uwsm-app -- obsidian -disable-gpu --enable-wayland-ime\""), { description = "Obsidian" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("uwsm-app -- typora --enable-wayland-ime"), { description = "Typora" })
hl.bind("SUPER + SHIFT + SLASH", hl.dsp.exec_cmd("uwsm-app -- 1password"), { description = "Passwords" })

-- Lua strings preserve URL fragments (#) without escaping.
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://chatgpt.com\""), { description = "ChatGPT" })
hl.bind("SUPER + SHIFT + ALT + A", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://grok.com\""), { description = "Grok" })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://app.hey.com/calendar/weeks/\""), { description = "Calendar" })
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://app.hey.com\""), { description = "Email" })
hl.bind("SUPER + SHIFT + Y", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://youtube.com/\""), { description = "YouTube" })
hl.bind("SUPER + SHIFT + ALT + G", hl.dsp.exec_cmd("omarchy-launch-or-focus-webapp WhatsApp \"https://web.whatsapp.com/\""), { description = "WhatsApp" })
hl.bind("SUPER + SHIFT + CTRL + G", hl.dsp.exec_cmd("omarchy-launch-or-focus-webapp \"Google Messages\" \"https://messages.google.com/web/conversations\""), { description = "Google Messages" })
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd("omarchy-launch-or-focus-webapp \"Google Photos\" \"https://photos.google.com/\""), { description = "Google Photos" })
hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://x.com/\""), { description = "X" })
hl.bind("SUPER + SHIFT + ALT + X", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://x.com/compose/post\""), { description = "X Post" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://reddit.com/\""), { description = "Reddit" })
hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd("omarchy-launch-webapp \"https://gitcms.dev\""), { description = "GitCMS" })

-- Notification bindings (swaync replaces mako)
hl.unbind('SUPER + COMMA')
hl.unbind('SUPER + SHIFT + COMMA')
hl.unbind('SUPER + CTRL + COMMA')
hl.unbind('SUPER + ALT + COMMA')
hl.unbind('SUPER + SHIFT + ALT + COMMA')
hl.bind("SUPER + COMMA", hl.dsp.exec_cmd("swaync-client --close-latest"), { description = "Close latest notification" })
hl.bind("SUPER + SHIFT + COMMA", hl.dsp.exec_cmd("swaync-client -C"), { description = "Close all notifications" })
hl.bind("SUPER + CTRL + COMMA", hl.dsp.exec_cmd("swaync-client -d && swaync-client -D | grep -q true && notify-send \"Silenced notifications\" || notify-send \"Enabled notifications\""), { description = "Toggle Do Not Disturb" })
hl.bind("SUPER + ALT + COMMA", hl.dsp.exec_cmd("swaync-client -t"), { description = "Toggle notification panel" })
hl.bind("SUPER + SHIFT + ALT + COMMA", hl.dsp.exec_cmd("swaync-client -t"), { description = "Toggle notification panel" })

-- Overwrite existing bindings, like putting Omarchy Menu on Super + Space
-- unbind = SUPER, SPACE
-- bindd = SUPER, SPACE, Omarchy menu, exec, omarchy-menu

-- Use the physical L key so lock still works reliably across keymap/input quirks.
hl.unbind('SUPER + CTRL + L')
hl.bind("SUPER + CTRL + code:46", hl.dsp.exec_cmd("~/.local/bin/lock-screen"), { description = "Lock system" })
hl.bind("SUPER + CTRL + D", hl.dsp.exec_cmd("~/.local/bin/toggle-system-theme"), { description = "Toggle system appearance" })
hl.bind("SUPER + CTRL + H", hl.dsp.exec_cmd("~/.local/bin/toggle-hdmi-scale"), { description = "Toggle BenQ scale (1x / 1.25x)" })

-- ── Screenshot bindings (swapped from defaults) ──
-- Print: direct to clipboard
-- Shift+Print: open image editor
hl.unbind('PRINT')
hl.unbind('SHIFT + PRINT')
hl.bind("PRINT", hl.dsp.exec_cmd("omarchy-cmd-screenshot smart clipboard"), { description = "Screenshot to clipboard" })
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("omarchy-cmd-screenshot"), { description = "Screenshot with editing" })

-- Zoom toggle (hyprzoom)
hl.bind("SUPER + Z", hl.dsp.exec_cmd("~/.local/bin/hyprzoom-toggle"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("~/.cargo/bin/hyprzoom zoom 1.0"))

-- ── Window Groups (Tabbed/Stacked) ──
-- Toggle group: groups current window with adjacent window (like browser tabs)
hl.bind("SUPER + SHIFT + G", hl.dsp.group.toggle(), { description = "Toggle window grouping" })
hl.bind("SUPER + ALT + G", hl.dsp.window.move({ out_of_group = true }), { description = "Move window out of group" })

-- Move window into group in direction
hl.bind("SUPER + ALT + LEFT", hl.dsp.window.move({ into_group = "l" }), { description = "Move window to group on left" })
hl.bind("SUPER + ALT + RIGHT", hl.dsp.window.move({ into_group = "r" }), { description = "Move window to group on right" })
hl.bind("SUPER + ALT + UP", hl.dsp.window.move({ into_group = "u" }), { description = "Move window to group on top" })
hl.bind("SUPER + ALT + DOWN", hl.dsp.window.move({ into_group = "d" }), { description = "Move window to group on bottom" })

-- Navigate within a group (switch tabs)
hl.bind("SUPER + ALT + TAB", hl.dsp.group.next(), { description = "Next window in group" })
hl.bind("SUPER + ALT + SHIFT + TAB", hl.dsp.group.prev(), { description = "Previous window in group" })
hl.bind("SUPER + CTRL + LEFT", hl.dsp.group.prev(), { description = "Previous group window" })
hl.bind("SUPER + CTRL + RIGHT", hl.dsp.group.next(), { description = "Next group window" })

-- Scroll through grouped windows
hl.bind("SUPER + ALT + mouse_down", hl.dsp.group.next(), { description = "Next window in group" })
hl.bind("SUPER + ALT + mouse_up", hl.dsp.group.prev(), { description = "Previous window in group" })

-- Jump to specific window in group by number (1-5)
hl.unbind('ALT + code:10')
hl.unbind('ALT + code:11')
hl.unbind('ALT + code:12')
hl.unbind('ALT + code:13')
hl.unbind('ALT + code:14')
hl.bind("ALT + 1", hl.dsp.exec_cmd("~/.local/bin/switch-group-window 1"))
hl.bind("ALT + 2", hl.dsp.exec_cmd("~/.local/bin/switch-group-window 2"))
hl.bind("ALT + 3", hl.dsp.exec_cmd("~/.local/bin/switch-group-window 3"))
hl.bind("ALT + 4", hl.dsp.exec_cmd("~/.local/bin/switch-group-window 4"))
hl.bind("ALT + 5", hl.dsp.exec_cmd("~/.local/bin/switch-group-window 5"))

-- ── Synchronized Workspaces (KDE-style) ──
-- Both monitors switch together: Super+N switches laptop to WS N, external to WS N+10
-- Laptop-only mode: just switches WS 1-6
-- Logical slots: 1-6  (laptop 1-6 / external 11-16)
--
-- Unbind all default workspace switching & moving (SUPER+1 through SUPER+0)
hl.unbind('SUPER + code:10')
hl.unbind('SUPER + code:11')
hl.unbind('SUPER + code:12')
hl.unbind('SUPER + code:13')
hl.unbind('SUPER + code:14')
hl.unbind('SUPER + code:15')
hl.unbind('SUPER + code:16')
hl.unbind('SUPER + code:17')
hl.unbind('SUPER + code:18')
hl.unbind('SUPER + code:19')
hl.unbind('SUPER + SHIFT + code:10')
hl.unbind('SUPER + SHIFT + code:11')
hl.unbind('SUPER + SHIFT + code:12')
hl.unbind('SUPER + SHIFT + code:13')
hl.unbind('SUPER + SHIFT + code:14')
hl.unbind('SUPER + SHIFT + code:15')
hl.unbind('SUPER + SHIFT + code:16')
hl.unbind('SUPER + SHIFT + code:17')
hl.unbind('SUPER + SHIFT + code:18')
hl.unbind('SUPER + SHIFT + code:19')

-- Also unbind relative workspace binds from omarchy defaults so they can't
-- create orphan workspaces outside the pair model.
hl.unbind('SUPER + TAB')
hl.unbind('SUPER + SHIFT + TAB')
hl.unbind('SUPER + mouse_down')
hl.unbind('SUPER + mouse_up')

-- Switch workspace pairs: laptop(1-6) + external(11-16)
-- Workspace mapping (6 workspaces total):
-- Super+1-3 → WS 1-3
-- Super+8-0 → WS 4-6
hl.bind("SUPER + code:10", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 1"), { description = "Switch to workspace 1" })
hl.bind("SUPER + code:11", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 2"), { description = "Switch to workspace 2" })
hl.bind("SUPER + code:12", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 3"), { description = "Switch to workspace 3" })
hl.bind("SUPER + code:17", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 4"), { description = "Switch to workspace 4" })
hl.bind("SUPER + code:18", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 5"), { description = "Switch to workspace 5" })
hl.bind("SUPER + code:19", hl.dsp.exec_cmd("~/.local/bin/hypr-switch-workspace 6"), { description = "Switch to workspace 6" })

-- Relative next/prev also use the pair switcher (wraps 1↔6)
hl.bind("SUPER + TAB", hl.dsp.exec_cmd("~/.local/bin/hypr-gesture-workspace next"), { description = "Next workspace pair" })
hl.bind("SUPER + SHIFT + TAB", hl.dsp.exec_cmd("~/.local/bin/hypr-gesture-workspace prev"), { description = "Previous workspace pair" })
hl.bind("SUPER + mouse_down", hl.dsp.exec_cmd("~/.local/bin/hypr-gesture-workspace next"), { description = "Scroll workspace pair forward" })
hl.bind("SUPER + mouse_up", hl.dsp.exec_cmd("~/.local/bin/hypr-gesture-workspace prev"), { description = "Scroll workspace pair backward" })

-- Silently move window to workspace on current monitor (stay put, no follow)
-- If on laptop: moves to WS 1-6. If on external: moves to WS 11-16.
hl.bind("SUPER + SHIFT + code:10", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 1"), { description = "Move window to workspace 1" })
hl.bind("SUPER + SHIFT + code:11", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 2"), { description = "Move window to workspace 2" })
hl.bind("SUPER + SHIFT + code:12", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 3"), { description = "Move window to workspace 3" })
hl.bind("SUPER + SHIFT + code:17", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 4"), { description = "Move window to workspace 4" })
hl.bind("SUPER + SHIFT + code:18", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 5"), { description = "Move window to workspace 5" })
hl.bind("SUPER + SHIFT + code:19", hl.dsp.exec_cmd("~/.local/bin/hypr-move-to-workspace 6"), { description = "Move window to workspace 6" })

hl.bind("SUPER + R", hl.dsp.exec_cmd("~/.local/bin/outloud toggle"))
