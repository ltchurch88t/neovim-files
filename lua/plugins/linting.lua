return {
  -- nvim-lint: surfaces ESLint / Ruff diagnostics that the LSP servers don't.
  -- Runs automatically on read/write/leave-insert. Linters that need a project
  -- config (eslint_d) stay quiet in files without one, so this is safe globally.
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufNewFile", "BufWritePost" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        astro = { "eslint_d" },
        python = { "ruff" },
      }

      local group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        group = group,
        callback = function()
          require("lint").try_lint()
        end,
      })

      vim.keymap.set("n", "<leader>cl", function()
        require("lint").try_lint()
      end, { desc = "Lint buffer" })
    end,
  },
}
