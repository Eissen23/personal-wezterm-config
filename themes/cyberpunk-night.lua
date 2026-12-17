local theme = {
    colors = {
        foreground = "#EAE6F5",
        background = "#100F1C",

        cursor_bg = "#5CE1E6",
        cursor_fg = "#100F1C",
        cursor_border = "#5CE1E6",

        selection_bg = "#3D2B56",
        selection_fg = "#FFFFFF",

        ansi = {
            "#222038", -- black
            "#FF5C9E", -- red (neon pink-red)
            "#5CE1A6", -- green (cyber mint)
            "#FFB84D", -- yellow (warm amber)
            "#4DA6FF", -- blue (monitor blue)
            "#B366FF", -- magenta (neon purple)
            "#5CE1E6", -- cyan (terminal cyan)
            "#D8D2EB", -- white
        },

        brights = {
            "#56517A", -- bright black
            "#FF85B8", -- bright red
            "#8AF0C2", -- bright green
            "#FFD17A", -- bright yellow
            "#7CC4FF", -- bright blue
            "#D199FF", -- bright magenta
            "#8DF0F4", -- bright cyan
            "#FFFFFF", -- bright white
        },

        split = "#3D2B56",
    },

    -- Tabs color
    tabs = {
        foreground = "#DDD6EE",
        background = "#141324",

        ansi = {
            "#222038", "#FF5C9E", "#5CE1A6", "#FFB84D",
            "#4DA6FF", "#B366FF", "#5CE1E6", "#DDD6EE",
        },

        brights = {
            "#56517A", "#FF85B8", "#8AF0C2", "#FFD17A",
            "#7CC4FF", "#D199FF", "#8DF0F4", "#FFFFFF",
        },
    },

    background = {
        {
            source = {
                File = 'C:/Users/ADMIN/.config/wezterm/backgrounds/cyperpurple.png',
            },
            opacity = 1,

            hsb = {
                brightness = 0.3,
                hue = 1.0,
                saturation = 1.0,
            },

            width = 'Cover',
            height = 'Cover',
            repeat_x = 'NoRepeat',
            repeat_y = 'NoRepeat',
            vertical_align = 'Middle',
            horizontal_align = 'Center',
        },
    }
}

return theme
