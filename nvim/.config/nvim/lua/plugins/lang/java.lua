-- Java / Spring Boot. Only loaded when a Java file is opened.
local function is_spring() return require("util.project").is_spring() end

local function start_jdtls()
	local mason = vim.fn.stdpath("data") .. "/mason/packages"
	local root = vim.fs.root(0, { "mvnw", "gradlew", "pom.xml", "build.gradle", "build.gradle.kts", ".git" })
		or vim.uv.cwd()
	-- One jdtls workspace per project
	local workspace = vim.fn.stdpath("cache")
		.. "/jdtls/"
		.. vim.fs.basename(root)
		.. "-"
		.. vim.fn.sha256(root):sub(1, 8)

	-- Debugging and test running (java-debug-adapter / java-test from Mason)
	local bundles =
		vim.fn.glob(mason .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar", true, true)
	for _, jar in ipairs(vim.fn.glob(mason .. "/java-test/extension/server/*.jar", true, true)) do
		local name = vim.fs.basename(jar)
		if name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" and name ~= "jacocoagent.jar" then
			table.insert(bundles, jar)
		end
	end
	if is_spring() then
		local ok, spring = pcall(require, "spring_boot")
		if ok then vim.list_extend(bundles, spring.java_extensions()) end
	end

	require("jdtls").start_or_attach({
		cmd = {
			mason .. "/jdtls/bin/jdtls",
			"--jvm-arg=-javaagent:" .. mason .. "/jdtls/lombok.jar", -- Lombok ships with Mason's jdtls
			"-data",
			workspace,
		},
		root_dir = root,
		capabilities = require("blink.cmp").get_lsp_capabilities(),
		init_options = { bundles = bundles },
		on_attach = function()
			-- Debug configs for every main class (incl. @SpringBootApplication)
			require("jdtls").setup_dap({ hotcodereplace = "auto" })
			require("jdtls.dap").setup_dap_main_class_configs()
		end,
		settings = {
			java = {
				configuration = { updateBuildConfiguration = "interactive" },
				eclipse = { downloadSources = true },
				maven = { downloadSources = true },
				signatureHelp = { enabled = true },
				contentProvider = { preferred = "fernflower" },
				inlayHints = { parameterNames = { enabled = "literals" } },
				sources = { organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 } },
			},
		},
	})
end

return {
	{
		"mfussenegger/nvim-jdtls",
		ft = "java",
		keys = {
			{ "<leader>jc", "<cmd>JdtUpdateConfig<cr>", ft = "java", desc = "jdtls: update config" },
			{ "<leader>jw", "<cmd>JdtWipeDataAndRestart<cr>", ft = "java", desc = "jdtls: wipe data & restart" },
			{ "<leader>je", "<cmd>JdtBytecode<cr>", ft = "java", desc = "jdtls: view bytecode" },
			{
				"<leader>jo",
				function() require("jdtls").organize_imports() end,
				ft = "java",
				desc = "Organize imports",
			},
			{
				"<leader>jv",
				function() require("jdtls").extract_variable() end,
				ft = "java",
				desc = "Extract variable",
			},
			{
				"<leader>jm",
				function() require("jdtls").extract_method(true) end,
				mode = "x",
				ft = "java",
				desc = "Extract method",
			},
			{
				"<leader>jt",
				function() require("jdtls").test_nearest_method() end,
				ft = "java",
				desc = "Debug nearest test",
			},
			{ "<leader>jT", function() require("jdtls").test_class() end, ft = "java", desc = "Debug test class" },
		},
		config = function()
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserJdtls", { clear = true }),
				pattern = "java",
				callback = start_jdtls,
			})
			start_jdtls() -- the buffer that triggered loading
		end,
	},

	-- Spring Boot language server (application.yml/properties completion,
	-- bean navigation). Only in projects whose build file uses Spring Boot.
	{
		"JavaHello/spring-boot.nvim",
		ft = { "java", "yaml", "jproperties" },
		cond = is_spring,
		dependencies = { "mfussenegger/nvim-jdtls" },
		opts = {},
	},
}
