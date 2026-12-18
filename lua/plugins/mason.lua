return {
	-- Package manager for LSP servers, formatters, linters and debuggers
	"mason-org/mason.nvim",

	opts = {
		-- Configure the Mason user interface
		ui = {
			-- Define icons for package installation states
			icons = {
				package_installed = "✓",
				package_pending = "➜",
				package_uninstalled = "✗",
			},
		},
	},
}
