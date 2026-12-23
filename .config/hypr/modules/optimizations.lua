hl.config({
    cursor = { -- See https://wiki.hypr.land/configuring/core/config-options/#cursor
        enable_hyprcursor   = true,
        no_break_fs_vrr     = 2,
        no_hardware_cursors = 0,
        use_cpu_buffer      = 2,
    },

    general = {
        allow_tearing = true,
    },

    misc = {
        vrr = 3,
    },

	opengl = {
		nvidia_anti_flicker = true,
	},

	render = { -- See https://wiki.hypr.land/configuring/core/config-options/#render
		async_commit          = true,
        commit_timing_enabled = true,
        direct_scanout        = 2,
        new_render_scheduling = true,
        non_shader_cm_interop = 2,
	},

    xwayland = {
        create_abstract_socket = true, -- See https://wiki.hypr.land/configuring/extra/xwayland/#abstract-unix-domain-socket
    },
})