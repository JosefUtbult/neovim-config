return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},

	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				"lua_ls",
				"bashls",
				"cssls",
				"html",
				"dockerls",
				"docker_compose_language_service",
				"jsonls",
				"autotools_ls",
				"marksman",
				"jedi_language_server",
				"yamlls",
				"lemminx",
				"arduino_language_server",
			},

			automatic_enable = true,
		},
	},

	{
		"jay-babu/mason-null-ls.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"nvimtools/none-ls.nvim",
		},
		opts = {
			-- Explicitly requested tools already have an installer.
			automatic_installation = {
				exclude = { "stylua", "checkmake", "hadolint", "black", "isort", "codespell" },
			},

			ensure_installed = {
				"stylua",
				"checkmake",
				"hadolint",
				"black",
				"isort",
				"codespell",
			},
		},
	},

	{
		"jay-babu/mason-nvim-dap.nvim",
		enabled = false,
		dependencies = {
			"mason-org/mason.nvim",
			"mfussenegger/nvim-dap",
		},
		opts = {
			ensure_installed = {
				"codelldb",
				"python",
			},
		},
	},
}
