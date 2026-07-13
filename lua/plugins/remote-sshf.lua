return {
	"nosduco/remote-sshfs.nvim",
	enabled=true,
	dependencies = {
		"nvim-telescope/telescope.nvim",
		"nvim-lua/plenary.nvim"
	},
	opts = {
		ui = {
			picker = 'telescope'
		}
	},
	keys = {
		{
			"<leader>ssh",
			":RemoteSSHFSConnect<CR>",
			desc = "Open SSHF connection"
		},
	}
}
