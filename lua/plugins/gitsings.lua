return {
	-- Git integration for tracking and managing changes within Neovim
	"lewis6991/gitsigns.nvim",

	opts = {
		-- Define gutter symbols for unstaged changes
		signs = {
			add          = { text = "┃" },
			change       = { text = "┃" },
			delete       = { text = "_" },
			topdelete    = { text = "‾" },
			changedelete = { text = "~" },
			untracked    = { text = "┆" },
		},

		-- Define gutter symbols for staged changes
		signs_staged = {
			add          = { text = "┃" },
			change       = { text = "┃" },
			delete       = { text = "_" },
			topdelete    = { text = "‾" },
			changedelete = { text = "~" },
			untracked    = { text = "┆" },
		},

		-- Configure Git change indicators and highlighting
		signs_staged_enable = true,
		signcolumn = true,
		numhl = false,
		linehl = false,
		word_diff = false,

		-- Monitor Git repository changes and follow renamed files
		watch_gitdir = {
			follow_files = true,
		},

		-- Automatically attach Gitsigns to tracked files
		auto_attach = true,
		attach_to_untracked = false,

		-- Disable inline Git blame by default
		current_line_blame = false,

		-- Configure inline Git blame appearance and behavior
		current_line_blame_opts = {
			virt_text = true,
			virt_text_pos = "eol",
			delay = 1000,
			ignore_whitespace = false,
			virt_text_priority = 100,
			use_focus = true,
		},

		-- Customize inline Git blame information
		current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",

		-- Use the default blame formatter
		blame_formatter = nil,

		-- Set gutter sign priority
		sign_priority = 6,

		-- Delay Git updates to reduce unnecessary processing
		update_debounce = 100,

		-- Use the default Git status formatter
		status_formatter = nil,

		-- Disable Gitsigns for files exceeding 40,000 lines
		max_file_length = 40000,

		-- Configure the floating hunk preview window
		preview_config = {
			style = "minimal",
			relative = "cursor",
			row = 0,
			col = 1,
		},

		-- Register buffer-local keybindings when Gitsigns attaches
		on_attach = function(bufnr)
			local gitsigns = require("gitsigns")

			-- Helper function for creating buffer-local mappings
			local function map(mode, l, r, opts)
				opts = opts or {}
				opts.buffer = bufnr
				vim.keymap.set(mode, l, r, opts)
			end

			-- Navigation: move between Git hunks
			-- Preserve native navigation when using diff mode
			map("n", "]c", function()
				if vim.wo.diff then
					vim.cmd.normal({ "]c", bang = true })
				else
					gitsigns.nav_hunk("next")
				end
			end)

			map("n", "[c", function()
				if vim.wo.diff then
					vim.cmd.normal({ "[c", bang = true })
				else
					gitsigns.nav_hunk("prev")
				end
			end)

			-- Hunk actions: stage or reset the current hunk
			map("n", "<leader>hs", gitsigns.stage_hunk)
			map("n", "<leader>hr", gitsigns.reset_hunk)

			-- Stage or reset selected changes in visual mode
			map("v", "<leader>hs", function()
				gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end)

			map("v", "<leader>hr", function()
				gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end)

			-- Buffer actions: stage or reset all changes in the current file
			map("n", "<leader>hS", gitsigns.stage_buffer)
			map("n", "<leader>hR", gitsigns.reset_buffer)

			-- Preview changes in floating windows or inline
			map("n", "<leader>hp", gitsigns.preview_hunk)
			map("n", "<leader>hi", gitsigns.preview_hunk_inline)

			-- Display detailed Git blame information for the current line
			map("n", "<leader>hb", function()
				gitsigns.blame_line({ full = true })
			end)

			-- Compare the current file against the index
			map("n", "<leader>hd", gitsigns.diffthis)

			-- Compare the current file against the previous commit (HEAD~)
			map("n", "<leader>hD", function()
				gitsigns.diffthis("~")
			end)

			-- Populate the quickfix list with repository or buffer changes
			map("n", "<leader>hQ", function()
				gitsigns.setqflist("all")
			end)

			map("n", "<leader>hq", gitsigns.setqflist)

			-- Toggle inline blame and word-level difference highlighting
			map("n", "<leader>tb", gitsigns.toggle_current_line_blame)
			map("n", "<leader>tw", gitsigns.toggle_word_diff)

			-- Define a text object for selecting Git hunks
			map({ "o", "x" }, "ih", gitsigns.select_hunk)
		end,
	},
}
