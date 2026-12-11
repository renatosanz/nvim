return {
	"nvim-telescope/telescope.nvim",
	event = "VeryLazy",
	opts = {
		pickers = {
			git_branches = { previewer = false, theme = "ivy", show_remote_tracking_branches = false },
			git_commits = { previewer = false, theme = "ivy" },
			grep_string = { previewer = false, theme = "ivy" },
			diagnostics = { previewer = false, theme = "ivy" },
			find_files = { previewer = true, theme = "ivy" },
			buffers = {
				sort_lastused = true,
				theme = "ivy",
				previewer = false,
			},
			current_buffer_fuzzy_find = { theme = "ivy" },
			resume = { previewer = true, theme = "ivy" },
			smart_open = { previewer = true, theme = "ivy" },
			live_grep = { theme = "ivy" },
		},
		defaults = {
			layout_config = {
				prompt_position = "bottom",
			},
		},
	},
}
