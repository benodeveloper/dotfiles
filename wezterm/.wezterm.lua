local wezterm = require("wezterm")
local config = {}
local act = wezterm.action

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.font = wezterm.font("JetBrainsMono Nerd Font Propo")
config.font_size = 14
config.line_height = 1.3
config.colors = {
  foreground    = "#a6a28c",
  background    = "#20201d",
  cursor_bg     = "#a6a28c",
  cursor_fg     = "#20201d",
  cursor_border = "#a6a28c",
  selection_fg  = "#fefbec",
  selection_bg  = "#6e6b5e",

  ansi = {
    "#20201d", -- black
    "#d73737", -- red
    "#60ac39", -- green
    "#ae9513", -- yellow
    "#6684e1", -- blue
    "#b854d4", -- magenta
    "#1fad83", -- cyan
    "#a6a28c", -- white
  },

  brights = {
    "#7d7a68", -- bright black (gray)
    "#d73737", -- bright red
    "#60ac39", -- bright green
    "#ae9513", -- bright yellow
    "#6684e1", -- bright blue
    "#b854d4", -- bright magenta
    "#1fad83", -- bright cyan
    "#fefbec", -- bright white
  },
}

-- Transparency & Blur (Matches vim.opt.winblend/pumblend)
-- config.window_background_opacity = 0.80
-- config.win32_system_backdrop = 'Acrylic'

-- Window Decor
config.window_padding = {
  left = 2,
  right = 2,
  top = 0,
  bottom = 0,
}
-- config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE" -- Minimalist look

-- ==========================================================
-- PERFORMANCE & INPUT (Optimized for Neovim)
-- ==========================================================
-- This ensures Ctrl + / works for your Snacks Terminal toggle
config.use_dead_keys = false
config.scrollback_lines = 5000
config.default_prog = { "powershell.exe" }
config.default_cursor_style = "BlinkingBar"

-- config.foreground_text_hsb = {
-- 	hue = 1.0,
-- 	saturation = 1.5,
-- 	brightness = 0.9,
-- }

-- config.background = {
-- 	{
-- 		source = { File = { path = "C:/Users/listo/OneDrive/Pictures/wezterm-bg.jpg" } },
-- 		opacity = 1,
-- 		width = "100%",
-- 		hsb = { brightness = 0.013 },
-- 	},
-- }

-- ==========================================================
-- KEYBINDINGS
-- ==========================================================
config.keys = {
  -- Make Option/Alt work properly for Neovim keymaps
  {
    key = "/",
    mods = "CTRL",
    action = wezterm.action.SendKey({ key = "/", mods = "CTRL" }),
  },
  { key = "V", mods = "CTRL", action = act.PasteFrom("Clipboard") }
}

-- config.window_frame = {
--   inactive_titlebar_bg = '#353535',
--   active_titlebar_bg = '#2b2042',
--   inactive_titlebar_fg = '#cccccc',
--   active_titlebar_fg = '#ffffff',
--   inactive_titlebar_border_bottom = '#2b2042',
--   active_titlebar_border_bottom = '#2b2042',
--   button_fg = '#cccccc',
--   button_bg = '#2b2042',
--   button_hover_fg = '#ffffff',
--   button_hover_bg = '#3b3052',
-- }

return config

