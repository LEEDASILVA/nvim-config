local opt = vim.opt

opt.scrolloff = 10

-- Enable line numbers
opt.number = true
opt.relativenumber = true

-- tabs & indentation
opt.tabstop = 2 -- 2 spaces for tabs (prettier default)
opt.shiftwidth = 2 -- 2 spaces for indent width
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- copy indent from current line when starting new one

opt.cursorline = true

opt.termguicolors = true
opt.background = "dark" -- color schemes that can be light or dark will be made dark
opt.signcolumn = "yes" -- show sign column so that text doesn't shift
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- turn off swap file
opt.swapfile = false

-- space will be a
opt.list = true
opt.listchars:append("space:·")

-- add spelling
opt.spelllang = "en_us"
opt.spell = true

opt.colorcolumn = "79"

-- keep undo history after closing a file
opt.undofile = true

-- case-insensitive search unless the pattern has a capital letter
opt.ignorecase = true
opt.smartcase = true

-- use the system clipboard for yank and paste
opt.clipboard = "unnamedplus"
