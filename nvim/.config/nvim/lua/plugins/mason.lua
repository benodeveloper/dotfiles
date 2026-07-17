require("mason").setup()
require("mason-lspconfig").setup {
    ensure_installed = { 
        "clangd",
        "ts_ls",
        "intelephense",
        "jdtls",
        -- "google-java-format",
        "ts_ls",
        "tailwindcss"
    },
}
