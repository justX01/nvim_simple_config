-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Install lazy.nvim if it is not already available
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"

  -- Clone the stable branch without downloading unnecessary Git objects
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    lazyrepo, lazypath
  })

  -- Display an error message and exit Neovim if installation fails
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

-- Add lazy.nvim to Neovim's runtime path
vim.opt.rtp:prepend(lazypath)

-- Define leader keys before initializing the plugin manager
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Initialize and configure lazy.nvim
require("lazy").setup({
  spec = {
    -- Load plugin specifications from the lua/plugins directory
    { import = "plugins" },
  },

  -- Set the fallback colorscheme during plugin installation
  install = { colorscheme = { "habamax" } },

  -- Enable automatic checks for plugin updates
  checker = { enabled = true },
})
