-- Get the absolute path to your plugins folder
local plugin_folder = vim.fn.stdpath("config") .. "/lua/plugins"

-- Read all the files in that directory
local files = vim.fn.readdir(plugin_folder)

for _, file in ipairs(files) do
    -- Only process .lua files, and explicitly skip this init.lua file to prevent an infinite loop
    if file:match("%.lua$") and file ~= "init.lua" then
        -- Strip the ".lua" extension to get the clean module name (e.g., "mason")
        local module_name = file:gsub("%.lua$", "")

        -- Require the file dynamically (e.g., require("plugins.mason"))
        require("plugins." .. module_name)
    end
end
