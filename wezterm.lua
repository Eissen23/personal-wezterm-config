local wezterm = require 'wezterm'
local act = wezterm.action
local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

local config = {}

-- Use config builder if available (WezTerm 20220807-113146-c2fee766 and later)
if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- Your configuration goes here
config.font = wezterm.font('JetBrainsMono Nerd Font Propo', { weight = 'Regular' })
config.freetype_load_target = 'Normal'  -- or 'Light'
config.freetype_render_target = 'Normal'
config.font_size = 11.0
config.initial_rows = 999
config.initial_cols = 999

-- Cursor
config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate = 800
config.animation_fps = 60
config.cursor_thickness = "2px"


-- Theme (change the theme name here: 'retrocode', 'tactical-noir', 'cyberpunk-night')
local themes = require('themes')
local theme = themes['cyberpunk-night']

local colors = {}
for k, v in pairs(theme.colors) do
    colors[k] = v
end
colors.tab_bar = {
    background = theme.tabs.background,
}
config.colors = colors

-- Configure tabline
tabline.setup({
    options = {
        theme = theme.tabs,
        theme_overrides = {
            normal_mode = {
                a = { fg = theme.colors.background, bg = theme.colors.cursor_bg },
                b = { fg = theme.colors.foreground, bg = theme.colors.ansi[1] },
                c = { fg = theme.tabs.foreground, bg = theme.tabs.background },
            },
            copy_mode = {
                a = { fg = theme.colors.background, bg = theme.colors.ansi[4] },
                b = { fg = theme.colors.ansi[4], bg = theme.colors.ansi[1] },
                c = { fg = theme.tabs.foreground, bg = theme.tabs.background },
            },
            search_mode = {
                a = { fg = theme.colors.background, bg = theme.colors.ansi[7] },
                b = { fg = theme.colors.ansi[7], bg = theme.colors.ansi[1] },
                c = { fg = theme.tabs.foreground, bg = theme.tabs.background },
            },
            tab = {
                active = { fg = theme.colors.brights[8], bg = theme.colors.selection_bg },
                inactive = { fg = theme.colors.brights[1], bg = theme.tabs.background },
                inactive_hover = { fg = theme.colors.foreground, bg = theme.colors.ansi[1] },
            },
        },
        section_separators = {
            left = wezterm.nerdfonts.ple_pixelated_squares_big,
            right = wezterm.nerdfonts.ple_pixelated_squares_big_mirrored,
        },
        component_separators = {
            left = wezterm.nerdfonts.ple_pixelated_squares_small,
            right = wezterm.nerdfonts.ple_pixelated_squares_small_mirrored,
        },
        tab_separators = {
            left = wezterm.nerdfonts.ple_pixelated_squares_big,
            right = wezterm.nerdfonts.ple_pixelated_squares_big_mirrored,
        },
    },

    sections = {
        tabline_b = '',
        tab_active = {
            { Attribute = { Intensity = 'Bold' } },
            { 'cwd', icon = wezterm.nerdfonts.md_folder, max_length = 14, padding = { left = 1, right = 1 } },
            { 'process', padding = { left = 0, right = 1 } },
            { 'zoomed', padding = 0 },
        },
        tab_inactive = {
            { 'cwd', icon = wezterm.nerdfonts.md_folder_outline, max_length = 14, padding = { left = 1, right = 1 } },
            { 'process', padding = { left = 0, right = 1 } },
        },
        tabline_x = '',
        tabline_y = { 'ram' },
        tabline_z = { 'cpu' },
    },
})
config.use_fancy_tab_bar  = false
config.show_new_tab_button_in_tab_bar = false
config.tab_max_width = 44

config.status_update_interval = 500
config.window_decorations = 'RESIZE'

-- Window settings
config.window_background_opacity = 1
config.window_padding = {
	left = 5,
	right = 5,
	top = 5,
	bottom = 5,
}
config.enable_scroll_bar = true
-- Start maximized on Windows
wezterm.on('gui-startup', function(cmd)
	local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
	window:gui_window():set_inner_size(1600, 900)
end)



config.background = theme.background

-- Right-click copy/paste
config.mouse_bindings = {
	{
		event = { Up = { streak = 1, button = 'Right' } },
		mods = 'NONE',
		action = wezterm.action_callback(function(window, pane)
			local sel = window:get_selection_text_for_pane(pane)
			if sel and sel ~= '' then
			-- Copy selected text
				window:perform_action(
				wezterm.action.CopyTo('ClipboardAndPrimarySelection'),
				pane
				)
			else
				-- Paste from clipboard
				window:perform_action(
					wezterm.action.PasteFrom('Clipboard'),
					pane
				)
			end
		end),
	},
}


-- For visual glitch
config.front_end = "OpenGL"  -- or try "OpenGL"
config.webgpu_preferred_adapter = nil  -- Let it auto-select


-- Default shell (optional - use PowerShell or cmd)
config.default_prog = {
    'pwsh.exe',
	'-NoProfile',
    '-NoExit',
    '-File',
    'C:/Users/ADMIN/.config/wezterm/wezterm-profile.ps1'
} -- or {'powershell.exe'} or {'cmd.exe'}

return config
