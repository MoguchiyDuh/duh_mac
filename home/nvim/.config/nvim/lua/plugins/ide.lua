return {
	{
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		opts = { headerMaxWidth = 80 },
		keys = {
			{
				"<leader>R",
				function()
					require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })
				end,
				desc = "Search & replace (project)",
			},
			{
				"<leader>R",
				function()
					require("grug-far").with_visual_selection()
				end,
				mode = "x",
				desc = "Search & replace selection",
			},
		},
	},

	{
		"Bekaboo/dropbar.nvim",
		event = { "BufReadPost", "BufNewFile" },
		keys = {
			{ "<leader>;", function() require("dropbar.api").pick() end, desc = "Breadcrumbs pick" },
		},
	},

	{
		"niekdomi/conflict.nvim",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			require("conflict").setup({
				default_mappings = {
					current = "<leader>gco",
					incoming = "<leader>gct",
					both = "<leader>gcb",
					base = "<leader>gcB",
					none = "<leader>gc0",
					next = "]x",
					prev = "[x",
				},
			})
		end,
	},

	{
		"folke/snacks.nvim",
		keys = {
			{ "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
			{ "grr", function() Snacks.picker.lsp_references() end, desc = "References" },
			{ "gri", function() Snacks.picker.lsp_implementations() end, desc = "Implementations" },
			{ "grt", function() Snacks.picker.lsp_type_definitions() end, desc = "Type definition" },
			{ "gO", function() Snacks.picker.lsp_symbols() end, desc = "Document symbols" },
		},
	},

	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		opts = {},
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
			{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
			{
				"[q",
				function()
					if require("trouble").is_open() then
						require("trouble").prev({ skip_groups = true, jump = true })
					else
						pcall(vim.cmd.cprevious)
					end
				end,
				desc = "Previous item",
			},
			{
				"]q",
				function()
					if require("trouble").is_open() then
						require("trouble").next({ skip_groups = true, jump = true })
					else
						pcall(vim.cmd.cnext)
					end
				end,
				desc = "Next item",
			},
		},
	},

	{
		"folke/which-key.nvim",
		opts = {
			spec = {
				{ "<leader>d", group = "debug" },
				{ "<leader>x", group = "trouble" },
			},
		},
	},
}
