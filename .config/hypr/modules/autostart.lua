-- Programs that are not installed are skipped.
local function start(program, args)
    hl.exec_cmd("command -v " .. program .. " >/dev/null && exec " .. program .. " " .. (args or ""))
end

hl.on("hyprland.start", function()
    -- System services
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hyprpm reload -n")

    -- Desktop
    start("ironbar")
    start("hyprpaper")
    start("hypridle")
    start("hyprlauncher", "-d")
    start("hyprsunset")
    start("swayosd-server")

    -- Tray
    start("nm-applet")
    start("blueman-applet")
    start("udiskie", "-aNt")

    -- Clipboard history
    start("wl-paste", "--type text --watch cliphist store")
    start("wl-paste", "--type image --watch cliphist store")
end)
