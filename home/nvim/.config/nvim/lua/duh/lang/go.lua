return {
	parsers = { "go", "gomod", "gosum", "gowork" },
	lsp = {
		gopls = {
			bin = "gopls",
			config = {
				settings = {
					gopls = {
						gofumpt = true,
						staticcheck = true,
						analyses = { unusedparams = true, shadow = true },
						hints = {
							assignVariableTypes = true,
							compositeLiteralFields = true,
							constantValues = true,
							functionTypeParameters = true,
							parameterNames = true,
							rangeVariableTypes = true,
						},
					},
				},
			},
		},
	},
	plugins = {
		{ "leoluz/nvim-dap-go", opts = {} },
	},
	dap = function()
		require("lazy").load({ plugins = { "nvim-dap-go" } })
	end,
}
