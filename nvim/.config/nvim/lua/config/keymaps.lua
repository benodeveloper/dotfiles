-- Core keymaps. Plugin keymaps live in their plugin spec (lua/plugins/*)
-- so that pressing them also lazy-loads the plugin.
local map = vim.keymap.set

-- Buffers
map("n", "<Tab>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })
map("n", "<leader>bD", "<cmd>bdelete!<cr>", { desc = "Force delete buffer" })
map("n", "<leader>bw", "<cmd>bwipeout<cr>", { desc = "Wipeout buffer" })
map("n", "<leader>q", "<cmd>bp|bd #<cr>", { desc = "Delete buffer, keep split" })
map("n", "<leader>bo", "<cmd>%bd|e#|bd #<cr>", { desc = "Delete other buffers" })
map("n", "<leader><Tab><Tab>", "<cmd>enew<cr>", { desc = "New scratch buffer" })

-- Splits
map("n", "<leader>|", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>-", "<cmd>split<cr>", { desc = "Horizontal split" })
map("t", "<leader>|", "<C-\\><C-n><cmd>vsplit<cr>", { desc = "Vertical split" })
map("t", "<leader>-", "<C-\\><C-n><cmd>split<cr>", { desc = "Horizontal split" })

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Diagnostics
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous diagnostic" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })

-- LSP
-- Neovim 0.11+ ships gra/gri/grn/grr/grt/grx; drop them so a plain `gr` doesn't
-- wait for 'timeoutlen'. Code action and rename stay on <leader>ca / <leader>cr.
for _, lhs in ipairs({ "gra", "gri", "grn", "grr", "grt", "grx" }) do
	pcall(vim.keymap.del, { "n", "x" }, lhs)
end
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
map("n", "gr", vim.lsp.buf.references, { desc = "References", nowait = true })
map("n", "gI", vim.lsp.buf.implementation, { desc = "Go to implementation" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename symbol" })
