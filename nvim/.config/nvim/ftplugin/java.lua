local jdtls = require('jdtls')
local home = os.getenv("HOME")

local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = home .. "/.cache/jdtls/workspace/" .. project_name

local jdtls_path = home .. "/.local/share/nvim/mason/packages/jdtls"
local lombok_path = home .. "/.local/share/nvim/mason/packages/jdtls/lombok.jar"

-- OS Detection for config_dir
local os_config = "linux"
if vim.fn.has("mac") == 1 then
  os_config = "mac"
elseif vim.fn.has("win32") == 1 then
  os_config = "win"
end
local config_dir = jdtls_path .. "/config_" .. os_config

local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
if launcher_jar:find("\n") then
  launcher_jar = vim.split(launcher_jar, "\n")[1]
end

-- Command to start JDTLS
local config = {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.protocol=true",
    "-Dlog.level=ALL",
    "-Xms1g",
    "-javaagent:" .. lombok_path,
    "--add-modules=ALL-SYSTEM",
    "--add-opens", "java.base/java.util=ALL-UNNAMED",
    "--add-opens", "java.base/java.lang=ALL-UNNAMED",
    
    "-jar", launcher_jar,
    "-configuration", config_dir,
    "-data", workspace_dir,
  },
  
  -- Root markers for Spring Boot/Java projects
  root_dir = jdtls.setup.find_root({'.git', 'mvnw', 'gradlew', 'pom.xml', 'build.gradle'}),

  -- Settings for Java behavior
  settings = {
    java = {
      progressReports = { enabled = true },
      signatureHelp = { enabled = true },
      completion = {
        favoriteStaticMembers = {
          "org.junit.jupiter.api.Assertions.*",
          "org.mockito.Mockito.*",
        },
      },
    },
  },

  on_attach = function(client, bufnr)
    -- Setup Java-specific Keymaps
    local opts = { buffer = bufnr, silent = true }
    
    vim.keymap.set("n", "<leader>jc", "<Cmd>JdtUpdateConfig<CR>", { buffer = bufnr, desc = "JDT: Update Config" })
    vim.keymap.set("n", "<leader>jw", "<Cmd>JdtWipeDataAndRestart<CR>", { buffer = bufnr, desc = "JDT: Wipe Data and Restart" })
    vim.keymap.set("n", "<leader>je", "<Cmd>JdtBytecode<CR>", { buffer = bufnr, desc = "JDT: View Bytecode" })
    vim.keymap.set("n", "<leader>tl", function() require("jdtls.tests").goto_log() end, { buffer = bufnr, desc = "JDT: Go to Log" })

    vim.api.nvim_exec_autocmds("LspAttach", {
      group = "UserLspConfig",
      buffer = bufnr,
      data = { client_id = client.id }
    })
  end,
}

-- Final safety check: Only start if we have the launcher and lombok
if launcher_jar ~= "" and vim.fn.filereadable(lombok_path) == 1 then
  jdtls.start_or_attach(config)
else
  if launcher_jar == "" then print("JDTLS: Launcher jar not found") end
  if vim.fn.filereadable(lombok_path) == 0 then print("JDTLS: Lombok jar not found. Run :MasonInstall lombok") end
end
