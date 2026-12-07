-- Image viewer: opening an image file shows the picture, and images in
-- Markdown render inline. Every format ImageMagick can read works (png, jpg,
-- gif, webp, avif, heic, jxl, svg, bmp, ico, tiff, ...).
--
-- Backend: Kitty graphics protocol in Kitty/Ghostty/WezTerm, ueberzugpp
-- elsewhere (e.g. Alacritty). Needs ImageMagick (`magick`) and, for the
-- fallback, ueberzugpp.

-- stylua: ignore
local image_exts = {
	"png", "jpg", "jpeg", "gif", "webp", "avif", "heic", "heif", "jxl",
	"svg", "bmp", "ico", "tif", "tiff",
}

local patterns, events = {}, {}
for _, ext in ipairs(image_exts) do
	table.insert(patterns, "*." .. ext)
	table.insert(patterns, "*." .. ext:upper())
	table.insert(events, "BufReadPre *." .. ext)
	table.insert(events, "BufReadPre *." .. ext:upper())
end

local function backend()
	local env = vim.env
	if env.KITTY_WINDOW_ID or env.GHOSTTY_RESOURCES_DIR or env.WEZTERM_PANE then return "kitty" end
	return "ueberzug"
end

return {
	{
		"3rd/image.nvim",
		ft = { "markdown", "norg", "vimwiki" },
		event = events,
		opts = {
			backend = backend(),
			processor = "magick_cli",
			integrations = {
				markdown = {
					enabled = true,
					clear_in_insert_mode = false,
					download_remote_images = true,
					only_render_image_at_cursor = false,
					filetypes = { "markdown", "vimwiki" },
				},
				html = { enabled = false },
				css = { enabled = false },
			},
			max_height_window_percentage = 70,
			window_overlap_clear_enabled = true,
			window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "blink-cmp-menu", "blink-cmp-documentation", "" },
			hijack_file_patterns = patterns,
		},
	},
}
