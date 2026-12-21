return {
	parsers = { "javascript", "typescript", "tsx", "jsdoc" },
	lsp = {
		ts_ls = { bin = "typescript-language-server" },
	},
	format = {
		javascript = { "biome" },
		javascriptreact = { "biome" },
		typescript = { "biome" },
		typescriptreact = { "biome" },
	},
}
