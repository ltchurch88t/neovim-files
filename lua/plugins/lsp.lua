return {
  -- Mason: installer for LSP servers / tools.
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  -- Auto-install the formatters/linters used by conform.nvim and nvim-lint.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = "VeryLazy",
    config = function()
      require("mason-tool-installer").setup({
        ensure_installed = {
          "stylua",    -- Lua formatter
          "prettierd", -- JS/TS/Astro/HTML/CSS/JSON/YAML/Markdown formatter
          "eslint_d",  -- JS/TS linter
          "ruff",      -- Python linter + formatter
        },
      })
    end,
  },

  -- LSP configuration for Neovim 0.11+ (vim.lsp.config / vim.lsp.enable).
  -- nvim-lspconfig ships the base server definitions under lsp/*; mason-lspconfig
  -- v2 auto-enables every installed server via vim.lsp.enable().
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp", -- to advertise completion capabilities
    },
    config = function()
      -- Advertise nvim-cmp's completion capabilities to ALL servers.
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })

      -- Per-server overrides. These merge on top of the base config that
      -- nvim-lspconfig provides, so we only specify what differs.
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } }, -- don't warn about the `vim` global
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
          },
        },
      })

      -- Buffer-local keymaps, set once per attaching server (modern idiom).
      vim.api.nvim_create_autocmd("LspAttach", {
        desc = "LSP keymaps",
        callback = function(ev)
          local map = function(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = "LSP: " .. desc })
          end
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", vim.lsp.buf.references, "References")
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("K", vim.lsp.buf.hover, "Hover docs")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>d", vim.diagnostic.open_float, "Line diagnostics")
          map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
          map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        end,
      })

      -- Install the servers and let mason-lspconfig auto-enable them.
      --   lua_ls -> Lua        ts_ls  -> TypeScript + JavaScript
      --   pyright-> Python     astro  -> Astro
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls", "pyright", "astro" },
        -- automatic_enable = true (default) calls vim.lsp.enable() for each.
      })
    end,
  },
}
