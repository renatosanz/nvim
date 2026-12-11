return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	lazy = false,
	opts = {
		view_options = {
			show_hidden = true,
		},
		default_file_explorer = true,
		skip_confirm_for_simple_edits = true,
	},
	keys = {
		{ "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
	},
}
