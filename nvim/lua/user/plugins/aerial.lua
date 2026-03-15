return {
	"stevearc/aerial.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>o", "<cmd>AerialToggle<CR>", desc = "Toggle outline" },
	},
	opts = {
		keymaps = {
			["{"] = false,
			["}"] = false,
			["j"] = "actions.next",
			["k"] = "actions.prev",
		},
	},
}
