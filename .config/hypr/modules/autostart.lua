-- Programs that are not installed are skipped.
local function start(program, args)
    hl.exec_cmd("command -v " .. program .. " >/dev/null && exec " .. program .. " " .. (args or ""))
end

hl.on("hyprland.start", function()
    -- System services
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    start("hyprpm", "reload -n")

    -- Desktop
    start("ironbar")
    start("hyprpaper")
    start("hypridle")
    start("hyprlauncher", "--daemon") -- Call 'hyprlauncher --toggle' later
    start("hyprsunset")
    start("swayosd-server")

    -- Tray
    start("nm-applet")
    start("blueman-applet")
    hl.exec_cmd("command -v swayosd-libinput-backend >/dev/null && pkexec swayosd-libinput-backend")
    start("udiskie", "--automount --no-notify --tray") -- See udiskie(8)

    -- Clipboard history
    start("wl-paste", "--type text --watch cliphist store")
    start("wl-paste", "--type image --watch cliphist store")
    
    -- Other
    hl.exec_cmd("sleep 4 && hyprctl notify 2 4000 0 $(hyprctl splash)") -- Fun splash notification
end)
