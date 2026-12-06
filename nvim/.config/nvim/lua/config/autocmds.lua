local group = vim.api.nvim_create_augroup("UserConfig", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

-- Redraw statusline on LSP progress
autocmd("User", { group = group, pattern = "LspProgress", command = "redrawstatus" })

-- Briefly highlight yanked text
autocmd("TextYankPost", {
	group = group,
	callback = function()
		vim.hl.on_yank({ timeout = 150 })
	end,
})

-- Treesitter highlighting + indentation for every filetype that has a parser.
-- Big files get the "bigfile" filetype from snacks.nvim and are skipped.
-- Started after the first redraw: compiling the queries of large grammars
-- (tsx, php) takes a few hundred ms once per session, so the file shows first.
autocmd("FileType", {
	group = group,
	callback = function(args)
		local buf = args.buf
		if vim.bo[buf].filetype == "bigfile" or not vim.treesitter.language.get_lang(vim.bo[buf].filetype) then
			return
		end
		-- a timer (unlike vim.schedule) lets Neovim redraw before it fires
		vim.defer_fn(function()
			if vim.api.nvim_buf_is_valid(buf) and pcall(vim.treesitter.start, buf) then
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end, 10)
	end,
})

-- Laravel helpers (:Artisan, <leader>l...) only inside Laravel projects
autocmd("User", {
	group = group,
	pattern = "VeryLazy",
	once = true,
	callback = function()
		if require("util.project").is_laravel() then
			require("util.laravel").setup()
		end
	end,
})
