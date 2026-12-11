local function cycle_terminal(step)
	local terms = Snacks.terminal.list()
	if #terms == 0 then
		return Snacks.terminal.toggle()
	end
	table.sort(terms, function(a, b)
		return a.buf < b.buf
	end)
	local current = vim.api.nvim_get_current_buf()
	local index = 1
	for i, term in ipairs(terms) do
		if term.buf == current then
			index = i
			break
		end
	end
	terms[(index - 1 + step) % #terms + 1]:show():focus()
end

local function new_terminal()
	local count = 1
	for _, term in ipairs(Snacks.terminal.list()) do
		local id = vim.b[term.buf].snacks_terminal and vim.b[term.buf].snacks_terminal.id
		if id then
			count = math.max(count, id + 1)
		end
	end
	Snacks.terminal.open(nil, { count = count })
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		dashboard = {
			preset = {
				header = [[

  ▀
█▀█▄█▀█▀█▀█

]],
				keys = {
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{ icon = "󰈙 ", key = "e", desc = "New File", action = ":ene | startinsert" },
					{
						icon = "󰂺 ",
						key = "n",
						desc = "Notes",
						action = ":lua Snacks.dashboard.pick('files', {cwd = [[~/Notes]]})",
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					},
					{
						icon = "󰒲 ",
						key = "z",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				function()
					local stats = require("lazy.stats").stats()
					local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
					return {
						align = "right",
						text = {
							{ " \u{f0e7} ", hl = "special" },
							{ stats.loaded .. "/" .. stats.count .. " plugins", hl = "footer" },
							{ " " .. ms .. "ms", hl = "special" },
						},
					}
				end,
			},
		},
	},
	keys = {
		{ "<leader>z", function() Snacks.picker.lines() end, desc = "File fuzzy find" },
		{ "<leader>d", function() Snacks.picker.diagnostics() end, desc = "Show diagnostics" },
		{ "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git branches" },
		{ "<leader>gc", function() Snacks.picker.git_log() end, desc = "Git commits" },
		{ "<leader>g*", function() Snacks.picker.grep_word() end, desc = "Grep string" },
		{ "<leader>pf", function() Snacks.picker.files() end, desc = "Find files" },
		{ "<leader>po", function() Snacks.picker.recent() end, desc = "Oldfiles" },
		{ "<leader>c", function() Snacks.picker.resume() end, desc = "Resume search" },
		{ "<leader>s", function() Snacks.picker.grep() end, desc = "Live grep" },
		{ "<leader>lg", function() Snacks.lazygit() end, desc = "LazyGit" },
		{
			"<C-t>",
			function()
				if next(vim.fn.getbufinfo({ buflisted = 1, modified = 1 })) ~= nil then
					vim.cmd("silent! wa")
				end
				Snacks.terminal.toggle()
			end,
			mode = { "n", "t" },
			desc = "Toggle terminal",
		},
		{ "++", new_terminal, mode = { "t" }, desc = "New terminal tab" },
		{ "}", function() cycle_terminal(1) end, mode = { "t" }, desc = "Next terminal tab" },
		{ "{", function() cycle_terminal(-1) end, mode = { "t" }, desc = "Prev terminal tab" },
		{ "<leader>Z", function() Snacks.zen() end, desc = "Toggle Zen Mode" },
	},
}
