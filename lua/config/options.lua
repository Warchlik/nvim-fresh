local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.termguicolors = true
opt.cmdheight = 1

-- Wcięcia
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Wyszukiwanie
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true

-- Pliki
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Splity
opt.splitright = true
opt.splitbelow = true

-- Inne
opt.wrap = false
opt.mouse = "a"
opt.clipboard = "unnamedplus"

-- Completion (zgodnie z podejściem natywnym 0.12)
opt.completeopt = { "menuone", "noselect" }
opt.complete:append("o") -- dodaj omni completion jako źródło
opt.pumheight = 5 -- max 5 pozycji w popup menu
opt.pumborder = "rounded"

vim.o.autocomplete = true
