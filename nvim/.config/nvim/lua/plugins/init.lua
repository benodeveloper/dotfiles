-- Load every plugin config in this folder (except this file).
-- A missing plugin (e.g. before :PlugInstall) only shows a warning
-- instead of breaking the rest of the configuration.
local plugin_folder = vim.fn.stdpath("config") .. "/lua/plugins"

for _, file in ipairs(vim.fn.readdir(plugin_folder)) do
	if file:match("%.lua$") and file ~= "init.lua" then
		local module_name = "plugins." .. file:gsub("%.lua$", "")
		local ok, err = pcall(require, module_name)
		if not ok then
			vim.notify(("Failed to load %s:\n%s"):format(module_name, err), vim.log.levels.WARN)
		end
	end
end
