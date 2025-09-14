require('events.startup').setup()
require('events.left-status').setup()
require('events.right_status').setup({ date_format = '%a %H:%M:%S' })
require('events.tab_title').setup({ hide_active_tab_unseen = false, unseen_icon = 'numbered_box' })

local wezterm = require('wezterm')
local theme = require('utils.switch_theme')
local platform = require('utils.platform')
local keys = require('config.bindings')
local mouse_bindings = require('config.mouse')
local key_tables = require('config.key_tables')
local colors = require('config.colors')

local config = wezterm.config_builder()

config.colors = colors

---Auto change theme based on system preferred
if theme.is_dark() then
    config.color_scheme = "Catppuccin Mocha (Gogh)"
    config.window_background_opacity = 0
    config.win32_system_backdrop = 'Tabbed'
else
    config.color_scheme = "Catppuccin Latte"
    config.window_background_opacity = 0
    config.win32_system_backdrop = 'Mica'
end

---Window
config.adjust_window_size_when_changing_font_size = false
config.window_padding = { left = 0, right = 0, top = 0, bottom = 0 }
config.window_close_confirmation = 'NeverPrompt'
config.enable_scroll_bar = false
config.audible_bell = 'Disabled'
config.visual_bell = {
    fade_in_function = 'EaseIn',
    fade_in_duration_ms = 250,
    fade_out_function = 'EaseOut',
    fade_out_duration_ms = 250,
    target = 'CursorColor',
}
config.max_fps = 120
config.disable_default_key_bindings = true
config.window_decorations = "TITLE|RESIZE"
config.window_frame = {
    font = wezterm.font('JetBrainsMono Nerd font', { weight = "Bold" }),
    font_size = 10
}

---Tab
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = false
config.tab_max_width = 20
config.show_tab_index_in_tab_bar = false
config.show_new_tab_button_in_tab_bar = false

---Font
config.font = wezterm.font('JetBrainsMono Nerd Font', { weight = "Bold", italic = false })
config.font_size = 11

---Animation
config.animation_fps = 1
config.cursor_blink_ease_in = 'Constant'
config.cursor_blink_ease_out = 'Constant'
config.default_cursor_style = 'BlinkingBar'
config.front_end = 'OpenGL' ---@type 'WebGpu' | 'OpenGL' | 'Software'

---Default startup program
if platform.is_win then
    config.default_domain = 'WSL:archlinux'
    config.default_cwd = "~"
elseif platform.is_linux or platform.is_mac then
    config.default_prog = { "bash", "-l" }
else
    error('Unknown program')
end

config.hyperlink_rules = wezterm.default_hyperlink_rules()
config.keys = keys
config.leader = { key = 'Space', mods = 'CTRL', timeout_milliseconds = 1000 }
config.mouse_bindings = mouse_bindings
config.key_tables = key_tables

return config
