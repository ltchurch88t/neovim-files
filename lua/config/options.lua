-- Set leader keys FIRST, before any plugin loads (lazy.nvim requirement).
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation (2 spaces; adjust per-language via ftplugin later if needed)
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- UI
opt.termguicolors = true    -- required for modern colorschemes / bufferline
opt.signcolumn = "yes"      -- keep gutter open so gitsigns/diagnostics don't shift text
opt.cursorline = true
opt.scrolloff = 8
opt.wrap = false
opt.splitright = true
opt.splitbelow = true

-- Files / undo
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Behavior
opt.mouse = "a"
opt.clipboard = "unnamedplus" -- use system clipboard
opt.updatetime = 250          -- faster CursorHold (helps illuminate/gitsigns)
opt.timeoutlen = 400          -- how long which-key waits before popping up
opt.completeopt = "menu,menuone,noselect"
