return {
	"folke/trouble.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	cmd = "Trouble",
	keys = {
		{ "<leader>D", "<cmd>Trouble diagnostics toggle<CR>", desc = "Trouble diagnostics (project)" },
		{ "<leader>d", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Trouble diagnostics (buffer)" },
		{ "<leader>tq", "<cmd>Trouble qflist toggle<CR>", desc = "Trouble quickfix" },
		{ "<leader>tl", "<cmd>Trouble loclist toggle<CR>", desc = "Trouble location list" },
	},
	opts = {},
}
