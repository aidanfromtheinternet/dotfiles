require("modules.environment")   -- environment variables
require("modules.permissions")   -- permission rules
require("modules.monitors")      -- monitors
require("modules.input")         -- keyboard, mouse, touchpad, gestures
require("modules.appearance")    -- gaps, borders, decoration, misc
require("modules.animations")    -- curves and animations
require("modules.layout")        -- scrolling layout and auto-fit
require("modules.rules")         -- window and layer rules
require("modules.keybinds")      -- every keyboard and mouse binding
require("modules.autostart")     -- programs started with the session
require("modules.optimizations") -- gaming and rendering performance

hl.config({
    ecosystem = {
        no_donation_nag = false, -- Disable the popup that shows up twice a year encouraging to donate
        no_update_news  = false, -- Disable the popup that shows up when you update Hyprland to a new version
    },
    misc = {
        enable_anr_dialog = false, -- Whether to enable the ANR (app not responding) dialog when your apps hang
    },
})