local formatters = {
	markdown = { "oxfmt" },
	html = { "prettierd", "djlint" },
	css = { "prettierd", "csskit" },
	lua = { "stylua" },
	python = { "black" },
	rust = { "rustfmt", lsp_format = "fallback" },
}

for _, ft in ipairs({
	"javascript",
	"javascriptreact",
	"typescript",
	"typescriptreact",
	"graphql",
	"json",
	"jsonc",
	"svelte",
}) do
	formatters[ft] = { "prettierd" }
end

return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = {
		formatters_by_ft = formatters,
	},
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" }, function(err)
					if not err then
						local mode = vim.api.nvim_get_mode().mode
						if vim.startswith(string.lower(mode), "v") then
							vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<esc>", true, false, true), "n", true)
						end
					end
				end)
			end,
			mode = { "n", "v" },
			desc = "Format buffer or selection",
		},
	},
}
