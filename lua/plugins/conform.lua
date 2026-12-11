return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = "n",
			desc = "Format buffer or selection",
		},
	},
	opts = {
		formatters_by_ft = {
			javascriptreact = { "prettierd" },
			markdown = { "oxfmt" },
			typescriptreact = { "prettierd" },
			javascript = { "prettierd" },
			typescript = { "prettierd" },
			graphql = { "prettierd" },
			html = { "prettierd", "djlint" },
			json = { "prettierd" },
			jsonc = { "prettierd" },
			css = { "prettierd", "csskit" },
			svelte = { "prettierd" },
			lua = { "stylua" },
			python = { "black" },
			rust = { "rustfmt", lsp_format = "fallback" },
		},
	},
}
