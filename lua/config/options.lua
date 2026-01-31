-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- ENABLE IMAGE PREVIEW PLUGIN
vim.g.neovim_image_enabled = 1
-- Disable lazyvim import order check
vim.g.lazyvim_check_order = false

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Web development defaults (2 spaces for most web files)
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

-- Better editing experience
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Better search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Better colors
vim.opt.termguicolors = true

-- Persistent undo
vim.opt.undofile = true
vim.opt.undolevels = 10000

-- Faster update time
vim.opt.updatetime = 200
vim.opt.timeoutlen = 300

-- Better completion
vim.opt.completeopt = "menu,menuone,noselect"

-- Split windows
vim.opt.splitright = true
vim.opt.splitbelow = true