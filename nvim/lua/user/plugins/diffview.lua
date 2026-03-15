return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
	event = "VeryLazy",
	config = function()
		require("diffview").setup()
		local diffview_open = false
		local history_open = false
		vim.keymap.set("n", "go", function()
			if diffview_open then
				vim.cmd("DiffviewClose")
				diffview_open = false
			else
				vim.cmd("DiffviewOpen")
				diffview_open = true
			end
		end, { desc = "Toggle diff view" })
		vim.keymap.set("n", "gh", function()
			if history_open then
				vim.cmd("DiffviewClose")
				history_open = false
			else
				vim.cmd("DiffviewFileHistory %")
				history_open = true
			end
		end, { desc = "Toggle file history" })
		vim.keymap.set("n", "gH", function()
			if history_open then
				vim.cmd("DiffviewClose")
				history_open = false
			else
				vim.cmd("DiffviewFileHistory")
				history_open = true
			end
		end, { desc = "Toggle project history" })
	end,
}
