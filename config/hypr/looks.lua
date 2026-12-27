--- LOOKS ---

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 5,
        border_size = 2,
        col = {
            active_border   = { colors = {"rgb(88c0d0)", "rgb(5e81ac)"}, angle = 45 },
            inactive_border = "rgb(4c566a)",
        },

        resize_on_border = false,
        allow_tearing = false,

        layout = "master",
    },

    decoration = {
        rounding       = 3,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.75,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
<<<<<<< HEAD
            size      = 20,
            passes    = 1,
=======
            size      = 10,
            passes    = 2,
>>>>>>> 1efe811 (fixed NordicSDDM and more)
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})


