local S     = require("modules.settings")
local home  = os.getenv("HOME")
local hypr  = os.getenv("XDG_CONFIG_HOME") or (home .. "/.config") .. "/hypr"
local cache = os.getenv("XDG_CACHE_HOME") or (home .. "/.cache")

local vars = {
    -- Cursor
    HYPRCURSOR_THEME = "breeze_cursors",
    HYPRCURSOR_SIZE  = "18",
    XCURSOR_THEME    = "breeze_cursors",
    XCURSOR_SIZE     = "18",

    -- Toolkits and portals
    ELECTRON_OZONE_PLATFORM_HINT = "wayland",
    QT_QPA_PLATFORM      = "wayland;xcb",
    QT_QPA_PLATFORMTHEME = "qt6ct",
    GDK_BACKEND          = "wayland",
    GTK_USE_PORTAL       = "1",

    -- Terminal tools
    EDITOR     = "micro -colorscheme simple",
    VISUAL     = "micro -colorscheme simple",
    PAGER      = "bat",
    MANPAGER   = "sh -c 'col -bx | bat -l man -p'",
    BAT_THEME  = "base16",
    PARU_PAGER = "bat --color always --file-name PKGBUILD -l PKGBUILD --pager builtin --paging always --strip-ansi always",

    -- Graphical tools
    -- nwg-displays (https://github.com/nwg-piotr/nwg-displays)
    -- MONITORS_PATH = hypr .. "/modules/monitors.lua",
    -- WORKSPACES_PATH = hypr .. "/modules/workspaces.lua",

    -- AUR builds
    AURDEST = cache .. "/aur/clone/",
}

for name, value in pairs(vars) do hl.env(name, value) end