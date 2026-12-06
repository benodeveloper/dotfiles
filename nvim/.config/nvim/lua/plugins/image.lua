-- Skip when there is no UI (headless) or no supported backend available
if #vim.api.nvim_list_uis() == 0 then
  return
end

require("image").setup({
  backend = vim.env.KITTY_WINDOW_ID and "kitty" or "ueberzug", -- kitty protocol in Kitty, ueberzug elsewhere
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = false,
      download_remote_images = true,
      only_render_image_at_cursor = false,
      filetypes = { "markdown", "vimwiki" }, -- Renders markdown images inline!
    },
    html = {
      enabled = false,
    },
    css = {
      enabled = false,
    },
  },
  max_width = nil,
  max_height = nil,
  max_width_window_percentage = nil,
  max_height_window_percentage = 50,
  window_overlap_clear_enabled = false, -- Toggles clearing images when windows overlap
  window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
})
