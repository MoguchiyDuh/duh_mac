return {
	parsers = { "kotlin" },
	lsp = {
		kotlin_lsp = { bin = "intellij-server" },
	},
	format = { kotlin = { "ktlint" } },
	lint = { kotlin = { "ktlint" } },
}
