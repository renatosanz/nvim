return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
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
