
-- Normal mode mappings
vim.keymap.set("n", "<leader>c", ":nohlsearch<CR>", { desc = "Clear search highlights" })

-- Y to EOL
vim.keymap.set("n", "Y", "y$", { desc = "Yank to end of line" })

-- Center screen when jumping
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })


-- Better paste behavior
vim.keymap.set("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })

-- Delete without yanking
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })

-- Buffer navigation
vim.keymap.set("n", "L", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "H", ":bprevious<CR>", { desc = "Previous buffer" })

-- Close the current buffer
vim.keymap.set("n", "<leader>bd", ":confirm bdelete<CR>", { desc = "Close current buffer (with confirm)" })

-- Delete all buffers EXCEPT the current one
vim.keymap.set('n', '<leader>bdP', function()
    local current = vim.api.nvim_get_current_buf()
    local buffers = vim.api.nvim_list_bufs()

    for _, bufnr in ipairs(buffers) do
        if bufnr ~= current and vim.api.nvim_buf_is_valid(bufnr) and vim.api.nvim_get_option_value("buflisted", { buf = bufnr }) then
            local buftype = vim.api.nvim_get_option_value("buftype", { buf = bufnr })
            if buftype == "terminal" then
                vim.cmd("bdelete! " .. bufnr)
            else
                vim.cmd("confirm bdelete " .. bufnr)
            end
        end
    end
    print("Other buffers cleared")
end, { desc = "Delete other buffers" })

-- Delete all buffers
vim.keymap.set('n', '<leader>bda', function()
    local buffers = vim.api.nvim_list_bufs()
    for _, bufnr in ipairs(buffers) do
        if vim.api.nvim_buf_is_valid(bufnr) and vim.api.nvim_get_option_value("buflisted", { buf = bufnr }) then
            local buftype = vim.api.nvim_get_option_value("buftype", { buf = bufnr })
            if buftype == "terminal" then
                vim.cmd("bdelete! " .. bufnr)
            else
                vim.cmd("confirm bdelete " .. bufnr)
            end
        end
    end
    print("All buffers closed")
end, { desc = "Delete all buffers" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Splitting & Resizing
vim.keymap.set("n", "<leader>|", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>_", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<A-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<A-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<A-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<A-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Toggle Neo-tree, jump to it and find current file in the tree
vim.keymap.set("n", "<leader>e", ":Neotree toggle left reveal<CR>", { desc = "Open file explorer" })

-- Telescope setup
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader><leader>', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>/', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>,', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

-- Tap Tab twice to create a new empty scratch buffer
vim.keymap.set("n", "<leader><Tab><Tab>", "<cmd>enew<cr>", { desc = "New empty draft" })

-- Tap z twice to center the cursor on the screen
vim.keymap.set("n", "zz", "zz", { desc = "Center screen" })

-- Manual Format File
vim.keymap.set("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format Code" })

-- Toggle for auto-formatting
vim.keymap.set("n", "<leader>tf", function()
  if vim.g.disable_autoformat then
    vim.g.disable_autoformat = false
    print("Auto-format: ENABLED")
  else
    vim.g.disable_autoformat = true
    print("Auto-format: DISABLED")
  end
end, { desc = "Toggle format on save" })
