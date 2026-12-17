local theme = {
    colors = {
        foreground = "#F5E9EC",
        background = "#170D12",

        cursor_bg = "#FF526F",
        cursor_fg = "#170D12",
        cursor_border = "#FF526F",

        selection_bg = "#713044",
        selection_fg = "#FFFFFF",

        ansi = {
            "#302027", -- black
            "#FF526F", -- red
            "#A8D88A", -- green
            "#FFD166", -- yellow
            "#75BFFF", -- blue
            "#E58BCE", -- magenta
            "#65D9CC", -- cyan
            "#E8DDE0", -- white
        },

        brights = {
            "#70515D", -- bright black
            "#FF8194", -- bright red
            "#C5F59F", -- bright green
            "#FFE29A", -- bright yellow
            "#A0D5FF", -- bright blue
            "#FFB1E5", -- bright magenta
            "#9AF3E5", -- bright cyan
            "#FFFFFF", -- bright white
        },

        split = "#713044",
    },
    -- Tabs color

    tabs = {
        foreground = "#E8D5D8",
        background = "#1A1115",

        ansi = {
            "#28171C", "#D1546A", "#A66B7D", "#C17A70",
            "#966078", "#C04C78", "#A77C88", "#E8D5D8",
        },

        brights = {
            "#60404A", "#FC456F", "#C18496", "#E89A91",
            "#BA829B", "#F0789D", "#D5A5B2", "#FFF0F2",
        },
    },

    background = {
        {
            source = {
                File = 'C:/Users/ADMIN/.config/wezterm/backgrounds/wezterm2.png',  -- Change this path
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