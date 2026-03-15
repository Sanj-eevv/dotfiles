return {
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = { "php" },
			handlers = {},
		},
	},
	{
		"mfussenegger/nvim-dap",
		dependencies = { "nvim-neotest/nvim-nio" },
		config = function()
			local dap = require("dap")
			dap.adapters.php = {
				type = "executable",
				command = "php-debug-adapter",
			}
			dap.configurations.php = {
				{
					type = "php",
					request = "launch",
					name = "Listen for Xdebug (Laravel Herd)",
					port = 9000,
				},
			}
			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DapBreakpoint", linehl = "", numhl = "" })
			vim.fn.sign_define(
				"DapBreakpointCondition",
				{ text = "◆", texthl = "DapBreakpointCondition", linehl = "", numhl = "" }
			)
			vim.fn.sign_define(
				"DapStopped",
				{ text = "▶", texthl = "DapStopped", linehl = "DapStoppedLine", numhl = "" }
			)
			vim.api.nvim_set_hl(0, "DapBreakpoint", { fg = "#e51400" })
			vim.api.nvim_set_hl(0, "DapBreakpointCondition", { fg = "#e51400" })
			vim.api.nvim_set_hl(0, "DapStopped", { fg = "#98c379" })
			vim.api.nvim_set_hl(0, "DapStoppedLine", { bg = "#2e4045" })

			vim.keymap.set("n", "<F5>", dap.continue, { desc = "DAP: Continue / start" })
			vim.keymap.set("n", "<F10>", dap.step_over, { desc = "DAP: Step over" })
			vim.keymap.set("n", "<F11>", dap.step_into, { desc = "DAP: Step into" })
			vim.keymap.set("n", "<F12>", dap.step_out, { desc = "DAP: Step out" })
			vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle breakpoint" })
			vim.keymap.set("n", "<leader>dr", dap.repl.toggle, { desc = "DAP: Toggle REPL" })
			vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "DAP: Terminate session" })
		end,
	},
	{
		"nvim-telescope/telescope-dap.nvim",
		dependencies = { "mfussenegger/nvim-dap", "nvim-telescope/telescope.nvim" },
		config = function()
			require("telescope").load_extension("dap")
			vim.keymap.set("n", "<leader>df", "<cmd>Telescope dap frames<cr>", { desc = "DAP: Frames" })
			vim.keymap.set(
				"n",
				"<leader>dB",
				"<cmd>Telescope dap list_breakpoints<cr>",
				{ desc = "DAP: List breakpoints" }
			)
		end,
	},
	{
		"theHamsta/nvim-dap-virtual-text",
		dependencies = { "mfussenegger/nvim-dap", "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-dap-virtual-text").setup({
				enabled = true,
				highlight_changed_variables = true,
				all_references = true,
			})
			vim.api.nvim_set_hl(0, "NvimDapVirtualText", { fg = "#565f89", italic = true })
			vim.api.nvim_set_hl(0, "NvimDapVirtualTextChanged", { fg = "#e0af68", italic = true })
			vim.api.nvim_set_hl(0, "NvimDapVirtualTextError", { fg = "#f7768e", italic = true })
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
		config = function()
			local dapui = require("dapui")
			dapui.setup({
				layouts = {
					{
						elements = { { id = "scopes", size = 1 } },
						size = 40,
						position = "left",
					},
				},
			})

			vim.keymap.set("n", "<leader>ds", function()
				dapui.toggle({ layout = 1 })
			end, { desc = "DAP: Toggle scopes" })
			vim.keymap.set("n", "<leader>dv", function()
				require("nvim-dap-virtual-text").toggle()
			end, { desc = "DAP: Toggle virtual text" })
			vim.keymap.set({ "n", "v" }, "<leader>de", dapui.eval, { desc = "DAP: Evaluate expression" })
		end,
	},
}
