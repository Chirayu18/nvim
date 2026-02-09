-- Leader keys (must be set before lazy.nvim loads)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Core options
local opt = vim.opt

-- Clipboard
vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.shiftround = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- UI
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.colorcolumn = "80,120"
opt.cmdheight = 0
opt.laststatus = 3
opt.showmode = false
opt.showmatch = true
opt.mouse = "a"

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Scrolling
opt.scrolloff = 5
opt.sidescrolloff = 8
opt.wrap = false

-- Completion
opt.completeopt = { "menuone", "noselect" }
opt.updatetime = 250
opt.timeoutlen = 300

-- Files
opt.undofile = true
opt.backup = false
opt.writebackup = false
opt.swapfile = false

-- Create undo directory
vim.schedule(function()
  vim.cmd("silent! call mkdir(stdpath('data').'/undos', 'p', '0700')")
  opt.undodir = vim.fn.stdpath("data") .. "/undos"
end)

-- Whitespace characters
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Wildmenu
opt.wildmode = "list:longest"
opt.wildignore = { "*/.git/*", "*/node_modules/*", "*/__pycache__/*", "*.pyc" }

-- Hide end-of-buffer tildes
opt.fillchars = { eob = " " }
