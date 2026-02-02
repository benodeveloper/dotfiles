return {
  {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 10,
        open_mapping = [[<C-/>]], -- This works in some terminals
        direction = 'horizontal',
        shade_terminals = true,
      })
    end
  }
}
