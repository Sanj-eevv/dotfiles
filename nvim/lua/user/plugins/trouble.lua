return {
	"folke/trouble.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	cmd = "Trouble",
	keys = {
		{ "<leader>tD", "<cmd>Trouble diagnostics toggle<CR>", desc = "Trouble diagnostics (project)" },
		{ "<leader>td", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Trouble diagnostics (buffer)" },
	},
	opts = {},
}
