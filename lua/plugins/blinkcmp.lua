return {
	-- Fast and extensible autocompletion engine
	"saghen/blink.cmp",

	-- Provides a collection of predefined code snippets
	dependencies = { "rafamadriz/friendly-snippets" },

	-- Use stable releases with prebuilt binaries
	version = "1.*",

	-- Alternative build methods for compiling from source
	-- build = "cargo build --release",
	-- build = "nix run .#build-plugin",

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
		-- Configure completion keybindings using the default preset
		-- Ctrl+y: Accept selected completion
		-- Ctrl+Space: Open completion menu or documentation
		-- Ctrl+n / Ctrl+p: Navigate completion items
		-- Up / Down: Navigate completion items
		-- Ctrl+e: Close completion menu
		-- Ctrl+k: Toggle signature help when enabled
		keymap = { preset = "default" },

		-- Configure visual appearance
		appearance = {
			-- Ensure proper icon alignment with monospaced Nerd Fonts
			nerd_font_variant = "mono",
		},

		-- Display completion documentation only when manually requested
		completion = {
			documentation = { auto_show = false },
		},

		-- Configure completion sources
		sources = {
			default = {
				"lsp",      -- Language server suggestions
				"path",     -- Filesystem paths
				"snippets", -- Code snippets
				"buffer",   -- Words from open buffers
			},
		},

		-- Prefer the Rust fuzzy matcher for performance and typo tolerance,
		-- falling back to Lua with a warning if Rust is unavailable
		fuzzy = { implementation = "prefer_rust_with_warning" },
	},

	-- Allow completion sources to be extended by other plugin specifications
	opts_extend = { "sources.default" },
}
