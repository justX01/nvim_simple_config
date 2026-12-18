return {
	-- Integrate the LazyGit terminal interface into Neovim
	"kdheepak/lazygit.nvim",

	-- Defer plugin loading until explicitly requested
	lazy = true,

	-- Load the plugin when any of these commands are executed
	cmd = {
		"LazyGit",
		"LazyGitConfig",
		"LazyGitCurrentFile",
		"LazyGitFilter",
		"LazyGitFilterCurrentFile",
	},

	-- Define a keybinding that loads and opens LazyGit on demand
	keys = {
		{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
	},
}
