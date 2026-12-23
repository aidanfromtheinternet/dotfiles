local S = require("modules.settings")

hl.config({
    general = { -- See https://wiki.hypr.land/configuring/core/config-options/#general
        border_size = 4,
        gaps_in     = 5,
        gaps_out    = 5,
        resize_on_border = false,
        col = {
            active_border   = { colors = { S.color_1, S.color_2 }, angle = 45 },
            inactive_border = S.color_inactive,
        },
        snap = {
            border_overlap = true,
            enabled        = true,
            respect_gaps   = true,
        },
    },

    decoration = { -- See https://wiki.hypr.land/configuring/core/config-options/#decoration
        active_opacity     = 1.0,
        dim_inactive       = true,
        dim_strength       = 0.1,
        dim_special        = 0.3,
        dim_around         = 0.0,
        fullscreen_opacity = 1.0,
        inactive_opacity   = 0.75,
        rounding           = 15,
        rounding_power     = 2.0,

        blur = {
            enabled           = true,
            size              = 4,
            passes            = 1,
            noise             = 0.125,
            contrast          = 1.25,
            brightness        = 0.9,
            variant           = "kawase",
            vibrancy          = 0.75,
            vibrancy_darkness = 0.05,
            ignore_opacity    = true,
            input_methods     = false,
            new_optimizations = true,
            xray              = true,
            special           = false, -- expensive
            popups            = false,
        },

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = S.color_shadow,
        },
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },

    misc = { -- See https://wiki.hypr.land/configuring/core/config-options/#misc
        disable_hyprland_logo   = false,
        force_default_wallpaper = 0,
        key_press_enables_dpms  = true,
        mouse_move_enables_dpms = true,
        col = {
            splash = S.color_splash,
        },
    },

    render = { -- See https://wiki.hypr.land/configuring/core/config-options/#render
        ctm_animation = 2,
        cm_auto_hdr   = 1,
    },

    xwayland = { -- See https://wiki.hypr.land/configuring/core/config-options/#rxwayland
        force_zero_scaling = true,
    },
})
