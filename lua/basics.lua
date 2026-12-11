-- Basic settings
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.wo.wrap = false
vim.opt.cursorline = true
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "auto"
vim.opt.backup = false
vim.opt.clipboard = "unnamedplus"
vim.opt.writebackup = true
vim.opt.swapfile = true
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", extends = "›", precedes = "‹" }
vim.opt.laststatus = 3
vim.opt.undofile = true
vim.opt.undolevels = 5000
vim.opt.pumheight = 10
vim.opt.scrolloff = 3
vim.opt.sidescrolloff = 3
vim.opt.timeoutlen = 250
vim.opt.foldenable = false
vim.opt.tabstop = 4 -- Number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth = 4 -- Size of an indent
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.softtabstop = 4 -- Number of spaces that a <Tab> counts for while editing

-- Auto resize splits when the terminal's window is resized
vim.api.nvim_create_autocmd({ "VimResized" }, {
	group = vim.api.nvim_create_augroup("EqualizeSplits", {}),
	callback = function()
		local current_tab = vim.api.nvim_get_current_tabpage()
		vim.cmd("tabdo wincmd =")
		vim.api.nvim_set_current_tabpage(current_tab)
	end,
	desc = "Resize splits with terminal window",
})

-- Basic mappings
local map = vim.keymap.set
map("n", "<leader>w", ":w!<CR>", { desc = "Force write file" })
map("n", "<leader>L", ":Lazy<CR>", { desc = "Open Lazy plugin manager" })
map("n", "Q", ":q!<cr>", { desc = "Exit", remap = true })

vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, { desc = "Show diagnostic float" })

-- paste without losing buffer
map("v", "p", '"_dP')

-- Buffer management (bufferline.nvim)
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Buffer Delete" })
map("n", "<leader>j", ":cnext<CR>", { silent = true, desc = "Go to next quickfix item" })
map("n", "<leader>k", ":cprevious<CR>", { silent = true, desc = "Go to previous quickfix item" })
