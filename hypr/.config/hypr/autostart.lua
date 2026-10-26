-- Run once per compositor start, not on config reload.
hl.on("hyprland.start", function()
    local commands = {
        "uwsm-app -- hypridle",
        "uwsm-app -- waybar",
        "uwsm-app -- fcitx5",
        "uwsm-app -- swaybg -i ~/.config/omarchy/current/background -m fill",
        "uwsm-app -- swayosd-server",
        "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1",
        "omarchy-cmd-first-run",
        "uwsm app -- hyprsunset",
        "systemctl --user import-environment WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP && dbus-update-activation-environment --systemd WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE XDG_CURRENT_DESKTOP && systemctl --user start swaync.service",
        "mconnect",
        "~/.local/bin/hypr-event-listener",
        "libinput-gestures-setup start",
        "wl-paste --watch cliphist store",
        "~/.local/bin/watch-system-theme",
    }
    for _, command in ipairs(commands) do
        hl.exec_cmd(command)
    end
end)
