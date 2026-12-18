return {
  -- Catppuccin colorscheme for Neovim
  "catppuccin/nvim",
  name = "catppuccin",

  -- Load the colorscheme before other plugins
  priority = 1000,

  config = function()
    require("catppuccin").setup({
      -- Configure highlighting integrations with other plugins
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        notify = false,
        mini = {
          enabled = true,
          indentscope_color = "",
        },
      },

      -- Display virtual diagnostic text in italics
      virtual_text = {
        errors = { "italic" },
        hints = { "italic" },
        warnings = { "italic" },
        information = { "italic" },
        ok = { "italic" },
      },

      -- Underline text associated with diagnostics
      underlines = {
        errors = { "underline" },
        hints = { "underline" },
        warnings = { "underline" },
        information = { "underline" },
        ok = { "underline" },
      },

      -- Enable background highlighting for LSP inlay hints
      inlay_hints = {
        background = true,
      },

      -- Customize the default color palette
      color_overrides = {},

      -- Define custom highlight groups
      custom_highlights = {},

      -- Enable default plugin integrations
      default_integrations = true,

      -- Disable automatic detection of plugin integrations
      auto_integrations = false,
    })

    -- Apply the Catppuccin colorscheme
    vim.cmd.colorscheme("catppuccin")
  end,
}
