return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
    },
    config = function()
      local signs = { Error = "󰅚 ", Warn = "󱄚 ", Hint = "󰌵 ", Info = "󰋽 " }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
      end
      
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { 
          "rust_analyzer", 
          "vtsls", 
          "eslint",
          "intelephense",  -- Best PHP language server
          "html",          -- HTML support (for Blade)
          "cssls",         -- CSS support
          "emmet_ls",      -- Emmet for HTML/Blade
          "tailwindcss",   -- Tailwind CSS (commonly used with Laravel)
        },
      })
      
      -- Global Diagnostic Config
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
      
      -- Rust Analyzer
      vim.lsp.config('rust_analyzer', {
        settings = {
          ["rust-analyzer"] = {
            cargo = { features = "all" },
            checkOnSave = { enable = true },
            check = { command = "clippy" },
            imports = { group = { enable = false } },
            completion = {
              postfix = { enable = false },
              autoimport = { enable = true },
              callable = { snippets = "fill_arguments" },
            },
            diagnostics = {
              enable = true,
              experimental = { enable = true }
            },
            hover = { actions = { enable = true } },
          },
        },
      })
      vim.lsp.enable('rust_analyzer')

      -- TypeScript/JavaScript
      vim.lsp.config('vtsls', {
        settings = {
          typescript = {
            inlayHints = {
              parameterNames = { enabled = "all" },
              variableTypes = { enabled = true },
            },
          },
        },
      })

      -- ESLint
      vim.lsp.config('eslint', {
        on_attach = function(client, bufnr)
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            command = "EslintFixAll",
          })
        end,
      })

      -- PHP/Laravel - Intelephense 
      vim.lsp.config('intelephense', {
        settings = {
          intelephense = {
            files = {
              maxSize = 5000000,
              associations = {
                "*.php",
                "*.blade.php",  
              },
            },
            format = {
              enable = true,
            },
            environment = {
              phpVersion = "8.3",
            },
            stubs = {
              -- Laravel stubs for better autocompletion
              "apache", "bcmath", "bz2", "calendar", "com_dotnet", "Core", 
              "ctype", "curl", "date", "dba", "dom", "enchant", "exif", 
              "FFI", "fileinfo", "filter", "fpm", "ftp", "gd", "gettext", 
              "gmp", "hash", "iconv", "imap", "intl", "json", "ldap", 
              "libxml", "mbstring", "meta", "mysqli", "oci8", "odbc", 
              "openssl", "pcntl", "pcre", "PDO", "pdo_ibm", "pdo_mysql", 
              "pdo_pgsql", "pdo_sqlite", "pgsql", "Phar", "posix", "pspell", 
              "readline", "Reflection", "session", "shmop", "SimpleXML", 
              "snmp", "soap", "sockets", "sodium", "SPL", "sqlite3", 
              "standard", "superglobals", "sysvmsg", "sysvsem", "sysvshm", 
              "tidy", "tokenizer", "xml", "xmlreader", "xmlrpc", "xmlwriter", 
              "xsl", "Zend OPcache", "zip", "zlib",
              -- Laravel specific
              "laravel", "phpunit",
            },
          },
        },
        filetypes = { "php", "blade" }, 
      })

      -- HTML Language Server
      vim.lsp.config('html', {
        filetypes = { "html", "blade" },
        init_options = {
          configurationSection = { "html", "css", "javascript" },
          embeddedLanguages = {
            css = true,
            javascript = true,
          },
          provideFormatter = true,
        },
      })

      -- CSS Language Server
      vim.lsp.config('cssls', {
        settings = {
          css = {
            validate = true,
            lint = {
              unknownAtRules = "ignore",
            },
          },
          scss = {
            validate = true,
            lint = {
              unknownAtRules = "ignore",
            },
          },
        },
      })

      -- Emmet (HTML/CSS expansion)
      vim.lsp.config('emmet_ls', {
        filetypes = { 
          "html", 
          "css", 
          "scss", 
          "javascript", 
          "javascriptreact", 
          "typescript", 
          "typescriptreact",
          "blade",
        },
      })

      -- Tailwind CSS
      vim.lsp.config('tailwindcss', {
        filetypes = { 
          "html", 
          "css", 
          "scss", 
          "javascript", 
          "javascriptreact", 
          "typescript", 
          "typescriptreact",
          "blade",
        },
        init_options = {
          userLanguages = {
            blade = "html", 
          },
        },
        settings = {
          tailwindCSS = {
            -- experimental = {
            --   classRegex = {
            --     -- Support for Blade class attributes
            --     [[class: ['"]([^'"]*)['"]]],
            --     [[:class=['"]([^'"]*)['"]]],
            --   },
            -- },
          },
        },
      })

      -- Global mappings
      vim.keymap.set('n', '<leader>do', vim.diagnostic.open_float)
      vim.keymap.set('n', 'dp', vim.diagnostic.goto_prev)
      vim.keymap.set('n', 'dn', vim.diagnostic.goto_next)

      -- LspAttach autocommand
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          
          -- Inlay hints
          if client.server_capabilities.inlayHintProvider then
            vim.lsp.inlay_hint.enable(false, { bufnr = ev.buf })

            vim.keymap.set('n', '<leader>ch', function()
              local current_state = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
              vim.lsp.inlay_hint.enable(not current_state, { bufnr = ev.buf })
              print("Inlay hints: " .. (not current_state and "Enabled" or "Disabled"))
            end, { buffer = ev.buf, desc = "Toggle Inlay Hints" })
          end

          -- Enable completion
          vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

          -- Buffer local mappings
          vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
          vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
          vim.keymap.set('n', '<leader>wa', vim.lsp.buf.add_workspace_folder, opts)
          vim.keymap.set('n', '<leader>wr', vim.lsp.buf.remove_workspace_folder, opts)
          vim.keymap.set('n', '<leader>wl', function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
          end, opts)
          vim.keymap.set('n', '<leader>dt', vim.lsp.buf.type_definition, opts)
          vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)  -- Added rename
          vim.keymap.set('n', '<leader>f', function()
            vim.lsp.buf.format({ async = true })
          end, opts)  -- Added formatting
        end,
      })
    end
  },
  
  -- LSP-based code-completion
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      'neovim/nvim-lspconfig',
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
    },
    config = function()
      local cmp = require'cmp'
      cmp.setup({
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<C-y>'] = cmp.mapping.confirm({ select = true, behavior = cmp.ConfirmBehavior.Insert }),
          ['<C-j>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
          ['<C-k>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert })
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
        }, {
          { name = 'path' },
          { name = 'buffer', keyword_length = 3 },  
        }),
        experimental = {
          ghost_text = true,
        },
      })

      -- Enable completing paths in :
      cmp.setup.cmdline(':', {
        sources = cmp.config.sources({
          { name = 'path' }
        })
      })
    end
  },
  
  {
    "ray-x/lsp_signature.nvim",
    event = "VeryLazy",
    opts = {},
    config = function(_, opts)
      require "lsp_signature".setup({
        doc_lines = 0,
        handler_opts = {
          border = "none"
        },
      })
    end
  },
}
