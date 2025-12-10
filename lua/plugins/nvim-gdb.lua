return {
	'sakhnik/nvim-gdb',
	config = function()
		vim.g.nvimgdb_config_override = {
			key_next			 = "<leader>dn",
			key_step			 = "<leader>ds",
			key_finish		 = "<leader>df",
			key_continue	 = "<leader>dc",
			key_until			 = "<leader>du",
			key_breakpoint = "<leader>db",
		}
	end
}
