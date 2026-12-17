local theme = {
    -- General color theme
    colors = {
        foreground = "#C4BFAE",
        background = "#101B17",

        cursor_bg = "#D66B60",
        cursor_fg = "#101B17",
        cursor_border = "#D66B60",

        selection_bg = "#3A4A42",
        selection_fg = "#E4DED0",

        ansi = {
            "#202823", -- black
            "#B7655B", -- red
            "#829B80", -- green
            "#B69A69", -- yellow
            "#718F87", -- blue
            "#A17D80", -- magenta
            "#78A99A", -- cyan
            "#C4BFAE", -- white
        },

        brights = {
            "#53645A",
            "#DB796C",
            "#9BB597",
            "#D0B783",
            "#91AAA0",
            "#C09294",
            "#91C2B0",
            "#E5DFD0",
        },

        split = "#31433B",
    },

    -- Tabs color
    tabs = {
        foreground = "#C4BFAE",
        background = "#101B17",

        ansi = {
            "#202823", "#B7655B", "#829B80", "#B69A69",
            "#718F87", "#A17D80", "#78A99A", "#C4BFAE",
        },

        brights = {
            "#53645A", "#DB796C", "#9BB597", "#D0B783",
            "#91AAA0", "#C09294", "#91C2B0", "#E5DFD0",
        },
    },

    -- Background for the whole theme 
    background = {
        {
            source = {
                File = 'C:/Users/ADMIN/.config/wezterm/backgrounds/wezterm.png',  -- Change this path
            },
            -- Adjust opacity (0.0 = invisible, 1.0 = fully visible)
            opacity = 1,

            -- How the image should fill the window
            hsb = {
                brightness = 0.1,  -- Darken the image (0.0 - 1.0)
                hue = 1.0,
                saturation = 1.0,
            },

            -- Image positioning and sizing
            width = 'Cover',   -- Changed from '100%'
            height = 'Cover',  -- Changed from '100%'
            repeat_x = 'NoRepeat',
            repeat_y = 'NoRepeat',
            vertical_align = 'Middle',
            horizontal_align = 'Center',
        },
    }

}

return theme