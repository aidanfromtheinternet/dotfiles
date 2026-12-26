local S = require("modules.settings")

local function run(keys, command, opts)
    hl.bind(keys, hl.dsp.exec_cmd(command), opts)
end

-- Applications
run(S.mod .. " + Q",         S.quick_terminal)
run(S.mod .. " + SHIFT + Q", S.terminal)
run(S.mod .. " + E",         S.file_manager)
run(S.mod .. " + space",     S.launcher)

-- Services
run(S.mod .. " + L",         "hyprlock")
run(S.mod .. " + M",         "hyprlock")
run(S.mod .. " + SHIFT + M", "hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
run(S.mod .. " + SHIFT + R", "hyprctl reload && hyprctl -q notify 5 4000 0 [hyprctl] Loaded configuration & command -v hyprpm >/dev/null && hyprpm reload -n")

-- Screen Printing
run(S.mod .. " + T",         "hyprscreenshot -n -o ~/Pictures/screenshots")
run(S.mod .. " + SHIFT + T", "hyprpicker -a -n")
run(S.mod .. " + SHIFT + G", "hyprctl hyprsunset reset {gamma,temperature,profile}")

hl.bind("Print", function()
    local m = hl.get_active_monitor()
    if m then
        hl.exec_cmd("hyprscreenshot -n -m " .. m.name .. " -o ~/Pictures/screenshots")
    end
end)

-- Window Managemenr
hl.bind(S.mod .. " + C",      hl.dsp.window.close())
hl.bind(S.mod .. " + V",      hl.dsp.window.float({ action = "toggle" }))
hl.bind(S.mod .. " + Return", hl.dsp.window.fullscreen())

for _, key in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(S.mod .. " + " .. key,         hl.dsp.focus({ direction = key }))
    hl.bind(S.mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = key }))
end

hl.bind(S.mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(S.mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- columns
hl.bind(S.mod .. " + bracketleft",  hl.dsp.layout("consume"))
hl.bind(S.mod .. " + bracketright", hl.dsp.layout("expel"))
hl.bind(S.mod .. " + ALT + E",      hl.dsp.layout("fit all"))

local function step_pixels(vertical) -- one step (px)
    local m = hl.get_active_monitor()
    local w, h = m.width, m.height
    if m.transform % 2 == 1 then w, h = h, w end -- if rotated
    return math.floor((vertical and h or w) / m.scale * S.resize_step)
end

local function resize_edge(edge, sign)
    local w = hl.get_active_window()
    if not w or (w.fullscreen and w.fullscreen ~= 0) then return end

    local others, has_left = 0, false
    for _, o in ipairs(hl.get_windows()) do
        if o.address ~= w.address and not o.floating
           and o.workspace and w.workspace and o.workspace.id == w.workspace.id then
            others = others + 1
            if o.at.x < w.at.x - 5 then has_left = true end
        end
    end

    if w.floating or others == 0 then
        if not w.floating then
            local x, y, width, height = w.at.x, w.at.y, w.size.x, w.size.y
            hl.dispatch(hl.dsp.window.float({ action = "set" }))
            hl.dispatch(hl.dsp.window.resize({ x = width, y = height }))
            hl.dispatch(hl.dsp.window.move({ x = x, y = y }))
        end
        local d = sign * step_pixels()
        local shift = (edge == "left") and -d / 2 or d / 2
        hl.dispatch(hl.dsp.window.resize({ x = d, y = 0, relative = true }))
        hl.dispatch(hl.dsp.window.move({ x = shift, y = 0, relative = true }))
        return
    end

    local step = sign * S.resize_step
    if edge == "right" then
        hl.dispatch(hl.dsp.layout(string.format("colresize %+.3f", step)))
    elseif has_left then
        hl.dispatch(hl.dsp.focus({ direction = "left" }))
        hl.dispatch(hl.dsp.layout(string.format("colresize %+.3f", -step)))
        hl.dispatch(hl.dsp.focus({ window = w }))
        hl.dispatch(hl.dsp.layout(string.format("colresize %+.3f", step)))
    end
end

local function bind_edge(key, edge, sign)
    hl.bind(S.mod .. " + ALT + " .. key,
        function() resize_edge(edge, sign) end, { repeating = true })
end

bind_edge("up",    "left",   1)
bind_edge("down",  "left",  -1)
bind_edge("right", "right",  1)
bind_edge("left",  "right", -1)

for key, sign in pairs({ up = -1, down = 1 }) do
    hl.bind(S.mod .. " + CTRL + " .. key, function()
        hl.dispatch(hl.dsp.window.resize({ x = 0, y = sign * step_pixels(true), relative = true }))
    end, { repeating = true })
end

hl.bind(S.mod .. " + End", function()
    local w = hl.get_active_window()
    if not w or (w.fullscreen and w.fullscreen ~= 0) then return end

    if w.floating then   -- tile it again first
        hl.dispatch(hl.dsp.window.float({ action = "unset" }))
    else
        -- if stacked with others, give it a column of its own
        for _, o in ipairs(hl.get_windows()) do
            if o.address ~= w.address and not o.floating
               and o.workspace and w.workspace and o.workspace.id == w.workspace.id
               and math.abs(o.at.x - w.at.x) <= 5 then
                hl.dispatch(hl.dsp.layout("expel"))
                break
            end
        end
    end

    hl.dispatch(hl.dsp.layout("fit active"))
end)

-- Workspace Navigation
for i = 1, 10 do
    local key = i % 10
    hl.bind(S.mod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(S.mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(S.mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(S.mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(S.mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(S.mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(S.mod .. " + G",         hl.dsp.workspace.toggle_special("games"))

-- Special Keys
local held = { locked = true, repeating = true }
run("XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", held)
run("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",      held)
run("XF86AudioMute",        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",     held)
run("XF86AudioMicMute",     "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",   held)

-- Using brightnessctl(1) for actual backlight dimming
run("XF86MonBrightnessUp",   "brightnessctl set +10%", { repeating = true })
run("XF86MonBrightnessDown", "brightnessctl set 10-%", { repeating = true })
-- Using hyprsunset for perceived dimming via color filters
-- run("XF86MonBrightnessUp",   "hyprctl hyprsunset gamma +10", { repeating = true })
-- run("XF86MonBrightnessDown", "hyprctl hyprsunset gamma -10", { repeating = true })

run("XF86AudioNext",  "playerctl next",       { locked = true })
run("XF86AudioPause", "playerctl play-pause", { locked = true })
run("XF86AudioPlay",  "playerctl play-pause", { locked = true })
run("XF86AudioPrev",  "playerctl previous",   { locked = true })

-- auto detect touchpad
hl.bind("XF86TouchpadToggle", function()
    local found = false
    touchpad_on = not touchpad_on
    for _, d in ipairs(hl.get_devices()) do
        if d.name and d.name:lower():find("touchpad") then
            hl.device({ name = d.name, enabled = touchpad_on })
            found = true
        end
    end
    hl.notification.create({
        text = not found and "No touchpad found"
               or (touchpad_on and "Touchpad on" or "Touchpad off"),
        duration = 1500, icon = "info",
    })
end, { locked = true })
