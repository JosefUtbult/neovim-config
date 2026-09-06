return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		config = function()
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"lua",
				"rust",
				"ruby",
				"vim",
				"html",
				"markdown_inline",
				"vimdoc",
				"python",
				"bash",
				"yaml"
			})

			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					-- Don't try to start Treesitter for filetypes
					-- that don't have a parser installed.
					local ok = pcall(vim.treesitter.start, args.buf)

					if not ok then
						return
					end
				end,
			})
		end,
	},
}
