-- Small Artisan helpers, only set up inside Laravel projects (see config/autocmds.lua)
local M = {}

function M.run(args)
	vim.cmd("botright 15split | terminal php artisan " .. args)
	vim.cmd.startinsert()
end

-- Fuzzy-pick an artisan command, then ask for its arguments
function M.pick()
	local result = vim.system({ "php", "artisan", "list", "--format=json" }, { text = true }):wait()
	local ok, data = pcall(vim.json.decode, result.stdout or "")
	if result.code ~= 0 or not ok then
		vim.notify("php artisan list failed:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
		return
	end

	local items = {}
	for _, cmd in ipairs(data.commands or {}) do
		if not cmd.hidden then
			table.insert(items, ("%-40s %s"):format(cmd.name, cmd.description or ""))
		end
	end

	require("fzf-lua").fzf_exec(items, {
		prompt = "Artisan> ",
		actions = {
			default = function(selected)
				local name = selected[1]:match("^(%S+)")
				vim.ui.input({ prompt = "php artisan " .. name .. " " }, function(args)
					if args then
						M.run(name .. " " .. args)
					end
				end)
			end,
		},
	})
end

function M.setup()
	vim.api.nvim_create_user_command("Artisan", function(o)
		if o.args == "" then
			M.pick()
		else
			M.run(o.args)
		end
	end, { nargs = "*", desc = "Run php artisan" })

	local map = vim.keymap.set
	map("n", "<leader>la", M.pick, { desc = "Artisan commands" })
	map("n", "<leader>lr", function() M.run("route:list") end, { desc = "Artisan route:list" })
	map("n", "<leader>lt", function() M.run("tinker") end, { desc = "Artisan tinker" })
	map("n", "<leader>lm", function() M.run("migrate") end, { desc = "Artisan migrate" })
end

return M
