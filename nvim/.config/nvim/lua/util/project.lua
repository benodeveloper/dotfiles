-- Detect the stack of the project Neovim was started in, so stack-specific
-- plugins and commands are only loaded where they are useful.
local M = {}

local cache = {}

local function find(markers)
	return vim.fs.find(markers, { upward = true, path = vim.uv.cwd(), limit = 1 })[1]
end

local function contains(file, needle)
	local f = file and io.open(file, "r")
	if not f then
		return false
	end
	local content = f:read("*a")
	f:close()
	return content:find(needle, 1, true) ~= nil
end

local function memo(name, fn)
	return function()
		if cache[name] == nil then
			cache[name] = fn() and true or false
		end
		return cache[name]
	end
end

M.is_laravel = memo("laravel", function()
	return find({ "artisan" })
end)

M.is_spring = memo("spring", function()
	local build = find({ "pom.xml", "build.gradle", "build.gradle.kts" })
	return contains(build, "spring-boot") or contains(build, "org.springframework.boot")
end)

M.is_rust = memo("rust", function()
	return find({ "Cargo.toml" })
end)

M.is_flutter = memo("flutter", function()
	return contains(find({ "pubspec.yaml" }), "flutter")
end)

return M
