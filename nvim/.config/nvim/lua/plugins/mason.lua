require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { 
        "clangd",
        "intelephense",
        "jdtls",
        -- "google-java-format",
        "ts_ls",
        "tailwindcss"
    },
}
