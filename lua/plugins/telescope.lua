return {
	"nvim-telescope/telescope.nvim",
	event = "VeryLazy",
	opts = {
		defaults = {
			previewer = false,
			layout_config = {
				prompt_position = "bottom",
			},
		},
		pickers = {
			git_branches = { theme = "ivy", show_remote_tracking_branches = false },
			git_commits = { theme = "ivy" },
			grep_string = { theme = "ivy" },
			diagnostics = { theme = "ivy" },
			find_files = { theme = "ivy", previewer = true },
			buffers = { theme = "ivy", sort_lastused = true },
			current_buffer_fuzzy_find = { theme = "ivy" },
			resume = { theme = "ivy", previewer = true },
			smart_open = { theme = "ivy", previewer = true },
			live_grep = { theme = "ivy" },
		},
	},
	keys = {
		{ "<leader>z", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "File fuzzy find" },
		{ "<leader>d", "<cmd>Telescope diagnostics<cr>", desc = "Show diagnostics" },
		{ "<leader>gb", "<cmd>Telescope git_branches<cr>", desc = "Git branches" },
		{ "<leader>gc", "<cmd>Telescope git_commits<cr>", desc = "Git commits" },
		{ "<leader>g*", "<cmd>Telescope grep_string<cr>", desc = "Grep string" },
		{ "<leader>pf", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<leader>po", "<cmd>Telescope oldfiles<cr>", desc = "Oldfiles" },
		{ "<leader>c", "<cmd>Telescope resume<cr>", desc = "Resume search" },
		{ "<leader>s", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
	},
}
