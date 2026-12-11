return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	lazy = false,
	opts = {
		options = {
			mode = "buffers",
			numbers = "ordinal",
			offsets = {
				{
					filetype = "NvimTree",
					text = "File Explorer",
					text_align = "left",
					separator = true,
				},
			},
		},
	},
	keys = {
		{ "tj", "<cmd>BufferLineCyclePrev<cr>", desc = "Go to previous buffer" },
		{ "tk", "<cmd>BufferLineCycleNext<cr>", desc = "Go to next buffer" },
		{ "tn", "<cmd>enew<cr>", desc = "Open new empty buffer" },
		{ "to", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
		{ "<leader>o", "<cmd>BufferLineCloseOthers<cr><cmd>only<cr>", desc = "Close other buffers and splits" },
	},
}
