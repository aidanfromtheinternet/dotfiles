local cache  = os.getenv("XDG_CACHE_HOME") or (home .. "/.cache")
local config = os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")
local home   = os.getenv("HOME")
local hypr   = os.getenv("XDG_CONFIG_HOME") or (home .. "/.config") .. "/hypr"
local S      = require("modules.settings")

local vars = {
    -- Cursor
    HYPRCURSOR_THEME = "breeze_cursors", -- Provided by 'breeze-cursors' (https://archlinux.org/packages/extra/x86_64/breeze-cursors/)
    HYPRCURSOR_SIZE  = "18",
    XCURSOR_THEME    = "breeze_cursors", -- See Xcursor(3)
    XCURSOR_SIZE     = "18",

    -- Toolkits and portals
    ELECTRON_OZONE_PLATFORM_HINT = "wayland", -- Scoped Electron apps prefer native Wayland
    QT_QPA_PLATFORM      = "wayland;xcb",     -- Scoped Qt apps prefer native Wayland
    QT_QPA_PLATFORMTHEME = "hyprqt6engine",
    GDK_BACKEND          = "wayland",         -- Scoped GTK apps prefer native Wayland
    GTK2_RC_FILES        = config .. "/gtk-2.0/gtkrc"
    GTK_USE_PORTAL       = "1",               -- Scoped GTK apps prefer using xdg-desktop-portal, eg. for file pickers.

    -- Terminal tools
    EDITOR     = "micro -colorscheme simple", -- Inherit terminal colors
    VISUAL     = "micro -colorscheme simple", --
    PAGER      = "bat",
    MANPAGER   = "sh -c 'col -bx | bat --language man --plain'", -- See bat(1)
    BAT_THEME  = "base16",                    -- Inherit terminal colors
    PARU_PAGER = "bat --color always --file-name PKGBUILD --language PKGBUILD --pager builtin --paging always --strip-ansi always", -- See paru (8)

    -- Graphical tools
    -- nwg-displays (https://github.com/nwg-piotr/nwg-displays)
    -- MONITORS_PATH = hypr .. "/modules/monitors.lua",
    -- WORKSPACES_PATH = hypr .. "/modules/workspaces.lua",

    -- AUR builds
    AURDEST = cache .. "/aur/clone/", -- eg. paru(8) will use /home/foo/.cache/aur/clone/bar to build AUR packages
}

for name, value in pairs(vars) do hl.env(name, value) end