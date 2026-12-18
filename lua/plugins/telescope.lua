return {
	-- Extensible fuzzy finder for files, buffers, text and more
	"nvim-telescope/telescope.nvim",

	-- Use the latest tagged release
	version = "*",

	-- Required and optional plugin dependencies
	dependencies = {
		-- Provides shared Lua utility functions
		"nvim-lua/plenary.nvim",

		-- Native FZF sorter for improved fuzzy search performance
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
	},
}
