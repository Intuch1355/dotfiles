-- General editor settings

local set = vim.opt

-- Line numbers
set.number = true
set.relativenumber = true

-- Indentation
set.expandtab = true
set.shiftwidth = 4
set.softtabstop = 4
set.tabstop = 4
set.smartindent = true

-- Editing
set.backspace = "indent,eol,start"
set.mouse = "a"
set.wrap = false
set.showmatch = true

-- Search
set.ignorecase = true
set.smartcase = true

-- Appearance
set.background = "dark"
set.signcolumn = "yes"
set.cursorline = true

-- Scrolling
set.scrolloff = 8

-- Undo
set.undofile = true

-- Splits
set.splitright = true
set.splitbelow = true

-- Clipboard
set.clipboard = "unnamedplus"

-- Custom commands
vim.api.nvim_create_user_command("W", "write", {})
vim.api.nvim_create_user_command("Wq", "write | quit", {})
vim.api.nvim_create_user_command("WQ", "write | quit", {})
