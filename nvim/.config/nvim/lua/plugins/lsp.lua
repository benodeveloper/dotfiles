-- Language servers. vim.lsp.enable() only starts a server when a buffer of one
-- of its filetypes is opened inside a matching project root, so e.g. tailwindcss
-- only runs in Tailwind projects and laravel_ls only next to an `artisan` file.
-- jdtls (Java) and rust-analyzer are started by their own plugins (plugins/lang).

local servers = {
	"lua_ls",
	-- Laravel / PHP / Blade
	"intelephense",
	"laravel_ls",
	-- TypeScript / React / Next.js
	"vtsls",
	"eslint",
	"tailwindcss",
	"html",
	"cssls",
	"jsonls",
	"emmet_language_server",
	-- Config files (JSON/YAML/TOML schemas: package.json, composer.json,
	-- tsconfig, docker-compose, GitHub Actions, Cargo.toml, ...)
	"yamlls",
	"taplo",
	-- Python
	"basedpyright",
	"ruff",
	-- C / C++
	"clangd",
}

-- Everything Mason installs (package names from the Mason registry)
local mason_packages = {
	-- LSP
	"lua-language-server",
	"intelephense",
	"laravel-ls",
	"vtsls",
	"eslint-lsp",
	"tailwindcss-language-server",
	"html-lsp",
	"css-lsp",
	"json-lsp",
	"emmet-language-server",
	"basedpyright",
	"ruff",
	"clangd",
	"jdtls",
	"vscode-spring-boot-tools",
	"yaml-language-server",
	"taplo",
	-- Debug adapters (see plugins/debug.lua)
	"java-debug-adapter",
	"java-test",
	"codelldb",
	"debugpy",
	"php-debug-adapter",
	"js-debug-adapter",
	-- Formatters
	"stylua",
	"prettierd",
	"prettier",
	"pint",
	"blade-formatter",
	"google-java-format",
	"clang-format",
	"shfmt",
}

return {
	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUpdate" },
		build = ":MasonUpdate",
		opts = { ui = { border = "rounded" } },
	},

	-- Installs/updates the tools above in the background, shortly after startup
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		dependencies = { "mason-org/mason.nvim" },
		cmd = { "MasonToolsInstall", "MasonToolsInstallSync", "MasonToolsUpdate", "MasonToolsClean" },
		opts = {
			ensure_installed = mason_packages,
			run_on_start = true,
			start_delay = 3000,
		},
	},

	{ "b0o/SchemaStore.nvim", version = false },

	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "saghen/blink.cmp", "b0o/SchemaStore.nvim" },
		config = function()
			vim.diagnostic.config({
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "",
						[vim.diagnostic.severity.WARN] = "",
						[vim.diagnostic.severity.INFO] = "",
						[vim.diagnostic.severity.HINT] = "",
					},
				},
				virtual_text = { prefix = "●" },
				float = { border = "rounded" },
				severity_sort = true,
			})

			-- Completion capabilities for every server
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
						telemetry = { enable = false },
					},
				},
			})

			vim.lsp.config("intelephense", {
				settings = {
					intelephense = {
						files = { maxSize = 5000000 }, -- index big vendor files too
					},
				},
			})

			-- JSON / YAML validation and completion from schemastore.org
			vim.lsp.config("jsonls", {
				settings = {
					json = {
						schemas = require("schemastore").json.schemas(),
						validate = { enable = true },
					},
				},
			})
			vim.lsp.config("yamlls", {
				settings = {
					yaml = {
						schemaStore = { enable = false, url = "" }, -- use SchemaStore.nvim instead
						schemas = require("schemastore").yaml.schemas(),
					},
				},
			})

			-- Emmet and Tailwind in Blade templates
			vim.lsp.config("emmet_language_server", {
				filetypes = {
					"html",
					"css",
					"scss",
					"javascriptreact",
					"typescriptreact",
					"blade",
				},
			})

			-- Use the project's virtualenv (.venv / venv) when there is one
			vim.lsp.config("basedpyright", {
				before_init = function(_, config)
					for _, name in ipairs({ ".venv", "venv" }) do
						local python = vim.fs.joinpath(config.root_dir or vim.uv.cwd(), name, "bin", "python")
						if vim.uv.fs_stat(python) then
							config.settings = vim.tbl_deep_extend("force", config.settings or {}, {
								python = { pythonPath = python },
							})
							break
						end
					end
				end,
			})

			-- Let ruff handle linting/imports; basedpyright handles hover & types
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if client and client.name == "ruff" then client.server_capabilities.hoverProvider = false end
				end,
			})

			vim.lsp.enable(servers)
		end,
	},
}
