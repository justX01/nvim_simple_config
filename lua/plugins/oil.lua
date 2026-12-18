return {
	-- File explorer that allows filesystem editing through Neovim buffers
	"stevearc/oil.nvim",

	---@module 'oil'
	---@type oil.SetupOpts

	-- Initialize Oil with its default configuration
	opts = {},

	-- Configure the icon provider
	dependencies = {
		{
			"nvim-mini/mini.icons",

			opts = {
				-- Use ASCII characters instead of Nerd Font glyphs
				style = "ascii",

				-- Customize icons by category
				default   = {},
				directory = {},
				extension = {},
				file      = {},
				filetype  = {},
				lsp       = {},
				os        = {},

				-- Allow all file extensions to be considered during icon resolution
				use_file_extension = function(ext, file)
					return true
				end,
			},
		},
	},

	-- Alternative icon provider
	-- dependencies = { "nvim-tree/nvim-web-devicons" },

	-- Disable lazy loading to ensure consistent file explorer behavior
	lazy = false,
}
