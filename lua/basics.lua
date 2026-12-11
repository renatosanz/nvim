-- Basic settings
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.wo.wrap = false
vim.opt.cursorline = true
vim.opt.ignorecase = true
vim.opt.incsearch = true
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.hlsearch = false
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "auto"
vim.opt.hidden = true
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
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.foldenable = false
-- vim.opt.background = "dark"
vim.opt.tabstop = 4 -- Number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth = 4 -- Size of an indent
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.softtabstop = 4 -- Number of spaces that a <Tab> counts for while editing

-- Basic mappings
local map = vim.keymap.set
map("n", "<leader>w", ":w!<CR>", { desc = "Force write file" })
map("n", "<leader>L", ":Lazy<CR>", { desc = "Open Lazy plugin manager" })

-- Buffer navigation (bufferline.nvim)
map("n", "tj", ":BufferLineCyclePrev<CR>", { desc = "Go to previous buffer" })
map("n", "tk", ":BufferLineCycleNext<CR>", { desc = "Go to next buffer" })
map("n", "tn", ":enew<CR>", { desc = "Open new empty buffer" })
map("n", "to", ":BufferLineCloseOthers<CR>", { silent = true, desc = "Close other buffers" })
map("n", "<leader>o", ":BufferLineCloseOthers<CR>:only<CR>", { silent = true, desc = "Close other buffers and splits" })

-- Buffer management (bufferline.nvim)
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Buffer Delete" })
map("n", "<leader>j", ":cnext<CR>", { silent = true, desc = "Go to next quickfix item" })
map("n", "<leader>k", ":cprevious<CR>", { silent = true, desc = "Go to previous quickfix item" })

map("n", "<c-h>", "<c-w>h", { desc = "Move to left window" })
map("n", "<c-l>", "<c-w>l", { desc = "Move to right window" })
map("n", "<c-j>", "<c-w>j", { desc = "Move to lower window" })
map("n", "<c-k>", "<c-w>k", { desc = "Move to upper window" })

-- map("n", "<leader>sv", "<C-w>v", { desc = "Split vertically" })
-- map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontally" })

map("n", "<C-Up>", ":resize +2<CR>", { desc = "Resize split horizontally (+2)" })
map("n", "<C-Down>", ":resize -2<CR>", { desc = "Resize split horizontally (-2)" })
map("n", "<C-Left>", ":vertical resize +2<CR>", { desc = "Resize split vertically (+2)" })
map("n", "<C-Right>", ":vertical resize -2<CR>", { desc = "Resize split vertically (-2)" })

map("n", "fd", "<cmd>ToggleTerm<cr>", { noremap = true, silent = true, desc = "Toggle terminal" })
map("n", "<c-x>", ":bd<CR>", { desc = "Close current buffer" })
-- map({ "n", "x", "o" }, "H", "^")
-- map({ "n", "x", "o" }, "L", "$")
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection one line down." })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection one line up." })

map("n", "Y", "y$", { desc = "Yank to end of line" })
map("n", "<leader>m", ":Mason<cr>", { desc = "Open Mason" })

-- paste without losing buffer
map("v", "p", '"_dP')

-- Yank entire buffer into default register
map("n", "gy", ":%y<CR>", { noremap = true, silent = true, desc = "Yank entire buffer into default register" })

-- search and replace
map(
	"n",
	"<leader>sr",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ silent = false, desc = "search & replace word" }
)

local opts = { buffer = 0 }
map("t", "<esc>", [[<C-\><C-n>]], opts)
map("t", "jk", [[<C-\><C-n>]], opts)
map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
map("v", "<leader>q", "<esc>", { desc = "Exit insert mode", remap = true })
map("n", "Q", ":q!<cr>", { desc = "Exit", remap = true })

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
-- Global LSP mappings
vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, { desc = "Show diagnostic float" })

vim.keymap.set("", "<leader>f", function()
	require("conform").format({ async = true }, function(err)
		if not err then
			local mode = vim.api.nvim_get_mode().mode
			if vim.startswith(string.lower(mode), "v") then
				vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", true)
			end
		end
	end)
end, { desc = "Format code and exit visual mode" })
