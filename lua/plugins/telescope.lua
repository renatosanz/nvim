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
}
