-- Get the capabilities from cmp to enable auto-imports
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Customize the diagnostic signs (Icons for Error, Warning, Info, Hint)
vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "", -- Nerd font icon for Error
            [vim.diagnostic.severity.WARN]  = "", -- Nerd font icon for Warning
            [vim.diagnostic.severity.INFO]  = "", -- Nerd font icon for Info
            [vim.diagnostic.severity.HINT]  = "", -- Nerd font icon for Hint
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
vim.lsp.config("ts_ls", {
    capabilities = capabilities,
    -- Note: In Neovim 0.11+, nvim-lspconfig already provides the default cmd, 
    -- filetypes, and root_dir for ts_ls automatically. You only need to define 
    -- them here if you want to override the defaults, but I've kept your custom 
    -- setup just in case you prefer it explicit!
    cmd = { 
        "typescript-language-server", 
        "--stdio"
    },
    filetypes = { 
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact"
    },
    root_dir = function(bufnr)
      return vim.fs.root(bufnr, { "package.json", "tsconfig.json", ".git" })
    end,
})
vim.lsp.enable("ts_ls")

-- Configure and enable Java (JDTLS)
vim.lsp.config("jdtls", {
    capabilities = capabilities,
    -- Use the system-wide jdtls command
    cmd = { 
      vim.fn.expand("~/.local/share/nvim/mason/packages/jdtls/bin/jdtls"),
      "--jvm-arg=-javaagent:" .. vim.fn.expand("~/.local/share/java/lombok.jar")
    },
})
vim.lsp.enable("jdtls")


vim.lsp.config("tailwindcss", {
  capabilities = capabilities,

  root_dir = vim.fs.root(0, {
    "tailwind.config.js",
    "tailwind.config.ts",
    'postcss.config.ts',
    'package.json',
    'tsconfig.json',
    'jsconfig.json'
  }),
})


vim.lsp.enable("tailwindcss")
