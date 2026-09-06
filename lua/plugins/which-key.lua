return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		init = function()
			vim.o.timeout = true
			vim.o.timeoutlen = 300
		end,
		opts = {
			win = {
				border = "single",
			},

			triggers = {
				{ "<leader>", mode = { "n", "v" } },
				{ "g", mode = { "n", "v" } },
				{ "z", mode = { "n", "v" } },
				{ "[", mode = { "n", "v" } },
				{ "]", mode = { "n", "v" } },
			},
		},
	},
}
