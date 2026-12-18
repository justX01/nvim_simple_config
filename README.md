# Neovim Configuration

A simple and modular Neovim configuration written in Lua.

## Philosophy

This configuration does not aim to be the best, fastest, or most feature-rich Neovim setup.

Its purpose is to provide a simple, functional, and easy-to-understand starting point for anyone who wants to build their own configuration without starting from scratch.

The main principles are:

- Simplicity over complexity.
- Readability over cleverness.
- Modularity over monolithic configuration.
- Customization over predefined workflows.
- Essential functionality without unnecessary plugins.

Every user has different needs and preferences. Feel free to modify, remove, or add anything to make this configuration your own.

## Features

- Lazy.nvim for plugin management.
- Catppuccin colorscheme.
- Blink.cmp for autocompletion.
- Mason for development tool management.
- Conform.nvim for code formatting.
- Telescope for fuzzy finding.
- Oil.nvim for file management.
- Gitsigns for Git integration.
- LazyGit for repository management.
- A simple startup dashboard.

## Requirements

- Neovim (a recent stable version).
- Git.
- Make.
- Ripgrep.
- LazyGit.
- A Nerd Font (recommended).

Additional tools may be required depending on the programming languages and plugins you use.

## Installation

The following instructions are intended for Linux and macOS.

If you already have a Neovim configuration, back it up before proceeding.

Clone this repository:

```bash
git clone https://github.com/justX01/nvim.git](https://github.com/justX01/nvim_simple_config.git ~/.config/nvim
```

Start Neovim:

```bash
nvim
```

Lazy.nvim will automatically install the configured plugins.

## Customization

The configuration is organized into separate Lua files to make customization easier.

Plugin configurations can be found in:

```text
~/.config/nvim/lua/plugins/
```

You can add, remove, or modify plugins according to your needs.

Most configuration files include comments explaining their purpose and options.

Language servers, formatters, and other development tools can be installed through Mason:

```vim
:Mason
```

Formatters must also be configured in Conform.nvim according to your preferred programming languages.

## Keybindings

The leader key is set to `Space`.

Some useful commands:

| Command | Description |
|---------|-------------|
| `:Lazy` | Manage plugins |
| `:Mason` | Manage development tools |
| `:Oil` | Open the file explorer |
| `:Telescope` | Open the fuzzy finder |
| `:LazyGit` | Open the Git interface |

Press `<leader>gg` to open LazyGit directly.

## Final Notes

This is not intended to be a complete Neovim distribution or a definitive configuration.

It is simply a foundation for learning, experimenting, and building a development environment that suits your own workflow.

Keep what you need, remove what you don't, and make it your own.
