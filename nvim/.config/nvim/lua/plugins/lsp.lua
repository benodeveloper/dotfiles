-- Get the capabilities from cmp to enable auto-imports
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Customize the diagnostic signs (Icons for Error, Warning, Info, Hint)
vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "", -- Nerd font icon for Error
			[vim.diagnostic.severity.WARN] = "", -- Nerd font icon for Warning
			[vim.diagnostic.severity.INFO] = "", -- Nerd font icon for Info
			[vim.diagnostic.severity.HINT] = "", -- Nerd font icon for Hint
		},
	},
	-- Optional: If you also want to clean up the virtual text at the end of the line
	virtual_text = {
		prefix = "●", -- Changes the default prefix character
	},
})

-- Configure and enable clangd
vim.lsp.config("clangd", {
	capabilities = capabilities,
})
vim.lsp.enable("clangd")

-- Configure and enable intelephense for PHP
vim.lsp.config("intelephense", {
	capabilities = capabilities,
})
vim.lsp.enable("intelephense")

-- Configure and enable ts_ls (TypeScript/React)
-- nvim-lspconfig provides cmd, filetypes and root markers.
vim.lsp.config("ts_ls", {
	capabilities = capabilities,
})
vim.lsp.enable("ts_ls")

-- Configure and enable Java (JDTLS), with Lombok support when the jar exists
local jdtls_cmd = { vim.fn.stdpath("data") .. "/mason/bin/jdtls" }
local lombok = vim.fn.expand("~/.local/share/java/lombok.jar")
if vim.uv.fs_stat(lombok) then
	table.insert(jdtls_cmd, "--jvm-arg=-javaagent:" .. lombok)
end
vim.lsp.config("jdtls", {
	capabilities = capabilities,
	cmd = jdtls_cmd,
})
vim.lsp.enable("jdtls")

vim.lsp.config("tailwindcss", {
	capabilities = capabilities,
})
vim.lsp.enable("tailwindcss")
