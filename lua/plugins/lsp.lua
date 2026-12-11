return {
	"neovim/nvim-lspconfig",
	event = "BufReadPre",
	dependencies = {
		{ "williamboman/mason.nvim", config = true },
		"williamboman/mason-lspconfig.nvim",
		"pmizio/typescript-tools.nvim",
	},
	config = function()
		local capabilities = vim.lsp.protocol.make_client_capabilities()
		capabilities = vim.tbl_deep_extend("force", capabilities, require("blink.cmp").get_lsp_capabilities({}, false))

		capabilities = vim.tbl_deep_extend("force", capabilities, {
			textDocument = {
				foldingRange = {
					dynamicRegistration = false,
					lineFoldingOnly = true,
				},
			},
		})

		local registry = require("mason-registry")
		for _, name in ipairs({ "stylua", "oxfmt" }) do
			local ok, pkg = pcall(registry.get_package, name)
			if ok and not pkg:is_installed() then
				pkg:install()
			end
		end

		require("mason-lspconfig").setup({
			ensure_installed = { "rust_analyzer", "clangd" },
			handlers = {
				function(server_name)
					-- typescript-tools owns TypeScript/JavaScript; ts_ls would attach twice.
					if server_name == "ts_ls" then
						return
					end
					require("lspconfig")[server_name].setup({
						capabilities = capabilities,
					})
				end,
			},
		})

		require("typescript-tools").setup({})
	end,
}
