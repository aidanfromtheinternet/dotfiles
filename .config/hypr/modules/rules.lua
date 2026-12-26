local S = require("modules.settings")

-- General fixes
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true,
              float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- Unique fixes
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "freecad",
    match = { class = "(?i)(org\\.freecad\\.)?freecad" },
    opaque          = true,
    scrolling_width = 1.0,
    xray            = false,
})

hl.window_rule({
    name  = "browsers",
    match = { class = "^(" .. table.concat(S.browsers, "|") .. ")$" },
    opaque          = true,
    scrolling_width = 1.0,
})

-- Game specific
hl.window_rule({
    name    = "games",
    match   = { class = S.games },
    content = "game",
    workspace    = "special:games",
    fullscreen   = true,
    immediate    = true,
    idle_inhibit = "always",
    no_anim      = true,
    no_blur      = true,
    no_shadow    = true,
    no_dim       = true,
    opaque       = true,
    rounding     = 0,
    border_size  = 0,
})

-- Layers
hl.layer_rule({
    name  = "blur-kitty-quick-access",
    match = { namespace = "kitty-quick-access" },
    blur  = true,
    xray  = false,
})

hl.on("layer.opened", function(layer)
    if layer.namespace == "kitty-quick-access" then
        hl.dispatch(hl.dsp.cursor.move({
            x = math.floor(layer.x + layer.w / 2),
            y = math.floor(layer.y + layer.h / 2),
        }))
    end
end)

hl.config({
    layers = {
        layers_hog_keyboard_focus = true,
    },
})
