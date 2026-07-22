return {
  -- Colorscheme (added by me; remove this block + the `install.colorscheme`
  -- line in config/lazy.lua if you'd rather use the default theme).
  {
    'iruzo/matrix-nvim',
    name = "matrix",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("matrix")
    end,
  },
  -- {
  --   "rose-pine/neovim",
  --   name = "rose-pine",
  --   lazy = false,
  --   priority = 1000, -- load before other UI plugins so colors are set first
  --   config = function()
  --     require("rose-pine").setup({
  --       variant = "moon",      -- auto | main | moon | dawn
  --       dark_variant = "moon", -- variant used when background = dark
  --     })
  --     vim.cmd.colorscheme("rose-pine")
  --   end,
  -- },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
          globalstatus = true, -- one statusline across all splits
          section_separators = "",
          component_separators = "|",
        },
      })
    end,
  },

  -- Buffer tabs across the top
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    config = function()
      require("bufferline").setup({
        options = {
          diagnostics = "nvim_lsp",
          offsets = { { filetype = "NvimTree", text = "File Explorer", separator = true } },
        },
      })
    end,
  },

  -- Indentation guide lines
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("ibl").setup()
    end,
  },

  -- Git signs in the gutter
  {
    "lewis6991/gitsigns.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        on_attach = function(bufnr)
          local gs = require("gitsigns")
          local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end
          map("n", "]h", gs.next_hunk, "Next git hunk")
          map("n", "[h", gs.prev_hunk, "Previous git hunk")
          map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
          map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
          map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
          map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
        end,
      })
    end,
  },

  -- Highlight other occurrences of the word under the cursor
  {
    "RRethy/vim-illuminate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("illuminate").configure({ delay = 200 })
    end,
  },

  -- Noice: nicer cmdline, messages, and LSP UI (hover/signature/progress).
  -- Builds on nui.nvim (already pulled in by neo-tree) + nvim-notify.
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    config = function()
      require("noice").setup({
        lsp = {
          -- Route LSP markdown through Treesitter so hover/docs are highlighted.
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
          },
        },
        presets = {
          bottom_search = true,   -- classic bottom cmdline for searches
          command_palette = true, -- cmdline + popupmenu together
          long_message_to_split = true,
          lsp_doc_border = true,
        },
      })
    end,
  },
}
