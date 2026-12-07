-- Debugging (DAP). Nothing here loads until a debug key is pressed.
--   Java / Spring Boot : via nvim-jdtls (plugins/lang/java.lua)
--   Rust               : rustaceanvim + codelldb (:RustLsp debuggables)
--   Python             : debugpy, picks the project's .venv
--   PHP / Laravel      : Xdebug ("Listen for Xdebug", port 9003)
--   JS / TS / Next.js  : js-debug (launch file, attach to `node --inspect`)
-- A project's .vscode/launch.json is picked up automatically as well.

local mason = vim.fn.stdpath("data") .. "/mason/packages"

local function setup_adapters(dap)
	-- PHP (Xdebug 3, default port 9003)
	dap.adapters.php = {
		type = "executable",
		command = "node",
		args = { mason .. "/php-debug-adapter/extension/out/phpDebug.js" },
	}
	dap.configurations.php = {
		{ type = "php", request = "launch", name = "Listen for Xdebug", port = 9003 },
	}

	-- JavaScript / TypeScript (Node, Next.js server side)
	dap.adapters["pwa-node"] = {
		type = "server",
		host = "localhost",
		port = "${port}",
		executable = {
			command = "node",
			args = { mason .. "/js-debug-adapter/js-debug/src/dapDebugServer.js", "${port}" },
		},
	}
	local js = {
		{
			type = "pwa-node",
			request = "launch",
			name = "Launch current file",
			program = "${file}",
			cwd = "${workspaceFolder}",
		},
		{
			type = "pwa-node",
			request = "launch",
			name = "Next.js: npm run dev",
			runtimeExecutable = "npm",
			runtimeArgs = { "run", "dev" },
			cwd = "${workspaceFolder}",
			console = "integratedTerminal",
		},
		{
			type = "pwa-node",
			request = "attach",
			name = "Attach to process (node --inspect)",
			processId = function() return require("dap.utils").pick_process() end,
			cwd = "${workspaceFolder}",
		},
	}
	for _, ft in ipairs({ "javascript", "typescript", "javascriptreact", "typescriptreact" }) do
		dap.configurations[ft] = js
	end
end

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
		},
		keys = {
			{ "<F5>", function() require("dap").continue() end, desc = "Debug: start / continue" },
			{ "<S-F5>", function() require("dap").terminate() end, desc = "Debug: stop" },
			{ "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Debug: toggle breakpoint" },
			{ "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
			{ "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
			{ "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
			{
				"<leader>DB",
				function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end,
				desc = "Debug: conditional breakpoint",
			},
			{ "<leader>Dc", function() require("dap").run_to_cursor() end, desc = "Debug: run to cursor" },
			{ "<leader>Dl", function() require("dap").run_last() end, desc = "Debug: run last" },
			{ "<leader>Dr", function() require("dap").repl.toggle() end, desc = "Debug: REPL" },
			{ "<leader>Du", function() require("dapui").toggle() end, desc = "Debug: toggle UI" },
			{ "<leader>De", function() require("dapui").eval() end, mode = { "n", "x" }, desc = "Debug: evaluate" },
		},
		config = function()
			local dap, dapui = require("dap"), require("dapui")
			setup_adapters(dap)
			require("dap-python") -- loads and configures the Python adapter

			dapui.setup()
			dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
			dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
			dap.listeners.before.event_exited["dapui"] = function() dapui.close() end

			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
			vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
		end,
	},

	-- Python: debugpy from Mason, runs code with the project's virtualenv.
	-- Loaded together with nvim-dap (see above), not on every Python file.
	{
		"mfussenegger/nvim-dap-python",
		config = function()
			require("dap-python").setup(mason .. "/debugpy/venv/bin/python")
			require("dap-python").resolve_python = function()
				for _, name in ipairs({ ".venv", "venv" }) do
					local python = vim.fs.joinpath(vim.uv.cwd(), name, "bin", "python")
					if vim.uv.fs_stat(python) then return python end
				end
				return vim.fn.exepath("python3")
			end
		end,
		keys = {
			{
				"<leader>Dt",
				function() require("dap-python").test_method() end,
				ft = "python",
				desc = "Debug test method",
			},
		},
	},
}
