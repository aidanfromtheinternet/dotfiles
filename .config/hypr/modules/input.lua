local S = require("modules.settings")

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        emulate_discrete_scroll = true,
        follow_mouse            = 1,
        sensitivity             = 0,
        accel_profile           = "flat",
        numlock_by_default      = true,

        touchpad = {
            natural_scroll          = false,
            drag_lock               = 0,
            middle_button_emulation = true,
            scroll_factor           = 0.5,
        },
    },

    cursor = {
        hide_on_tablet = true,
    },

    gestures = {
        workspace_swipe_invert = true,
        workspace_swipe_use_r  = true,
        scrolling = {
            move_snap_to_grid = true,
            move_snap_cursor  = true,
        },
    },
})

-- Touchpad gestures
local function gesture(direction, fingers, action)
    hl.gesture({
        direction = direction, fingers = fingers, action = action,
        mods = S.mod, scale = 1.5, disable_inhibit = false,
    })
end

gesture("horizontal", 3, "workspace")
gesture("horizontal", 2, "scroll_move")
gesture("vertical",   3, "workspace")
