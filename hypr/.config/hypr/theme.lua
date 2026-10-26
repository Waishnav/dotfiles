-- Omarchy reloads Hyprland after swapping the theme directory.
-- Prefer a theme's native Lua override; otherwise use its generated palette.
local root = os.getenv("HOME") .. "/.config/omarchy/current/"
local native = io.open(root .. "theme/hyprland.lua", "r")
if native then
    native:close()
    dofile(root .. "theme/hyprland.lua")
    return
end

local palette = assert(io.open(root .. "theme/colors.toml", "r"))
local colors = {}
for line in palette:lines() do
    local key, hex = line:match('^(%w+)%s*=%s*"#(%x%x%x%x%x%x)"')
    if key then colors[key] = "rgb(" .. hex .. ")" end
end
palette:close()

local name_file = io.open(root .. "theme.name", "r")
local name = name_file and name_file:read("*l")
if name_file then name_file:close() end
-- Kanagawa's supplied override uses foreground instead of accent.
local border = assert(name == "kanagawa" and colors.foreground or colors.accent)
hl.config({
    general = { col = { active_border = border } },
    group = { col = { border_active = border } },
})
