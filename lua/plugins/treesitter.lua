return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- classic API (nvim-treesitter.configs); `main` is the incompatible rewrite
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdate", "TSInstall", "TSInstallInfo" },
    dependencies = {
      -- Syntax-aware text objects (vif/daf/vic ...) and function/class motions.
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = function()
      require("nvim-treesitter.configs").setup({
        -- A small starter set; parsers build with your C compiler.
        ensure_installed = {
          "lua", "vim", "vimdoc", "bash", "json", "yaml", "markdown", "markdown_inline",
          -- Languages requested: TS/JS, Python, Astro (+ html/css that Astro embeds)
          "typescript", "tsx", "javascript", "python", "astro", "html", "css",
        },
        auto_install = true,     -- install parser for a filetype when first opened
        highlight = { enable = true },
        indent = { enable = true },
        textobjects = {
          select = {
            enable = true,
            lookahead = true, -- jump forward to the textobject if not already on one
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true, -- record moves in the jumplist
            goto_next_start = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
            goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
          },
        },
      })
    end,
  },
}
