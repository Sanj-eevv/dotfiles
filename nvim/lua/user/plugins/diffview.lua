return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
	keys = {
		{ "<leader>vo", "<cmd>DiffviewOpen<CR>", desc = "Diff view open" },
		{ "<leader>vh", "<cmd>DiffviewFileHistory %<CR>", desc = "Diff view file history" },
		{ "<leader>vH", "<cmd>DiffviewFileHistory<CR>", desc = "Diff view project history" },
		{ "<leader>vq", "<cmd>DiffviewClose<CR>", desc = "Diff view close" },
	},
}
