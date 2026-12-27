vim.g.mapleader = " "

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.smartindent = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.swapfile = false

vim.o.hlsearch = false
vim.o.incsearch = true

vim.o.termguicolors = true
vim.o.colorcolumn = "0"
vim.o.cursorline = true
vim.o.guicursor = "" -- keep insert mode with block cursor

vim.o.winborder = "rounded"
-- yeh cuz vim looks better
vim.o.fillchars = "vert:|,horiz:~"
vim.o.cmdheight = 1
vim.o.laststatus = 0

-- clipboard
vim.o.clipboard = "unnamedplus"

-- Remove netrw banner info cuz it be anoying sometimes
vim.g.netrw_banner = 0
