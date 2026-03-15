# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repo Is

A personal dotfiles repo managing Neovim, tmux, and Kitty terminal configurations. The primary focus is a full-stack web dev Neovim setup with strong PHP/Laravel support.

## Installation

```bash
./install   # symlinks configs into ~/.config/nvim, ~/.config/kitty, ~/.tmux.conf, ~/.local/bin
```

The install script links `nvim/` → `~/.config/nvim`, `kitty/` → `~/.config/kitty`, `tmux/tmux.conf` → `~/.tmux.conf`, and scripts in `scripts/` → `~/.local/bin`.

## Neovim Architecture

**Entry point**: `nvim/init.lua` loads `options`, `keymaps`, and `lazy` (plugin manager).

**Plugin configuration**: Every plugin lives in its own file under `nvim/lua/user/plugins/`. Lazy.nvim auto-discovers them via `nvim/lua/user/lazy.lua`.

**LSP setup** (`nvim/lua/user/plugins/lspconfig.lua`):
- Servers managed by Mason: `lua_ls`, `ts_ls`, `intelephense`, `vue_ls`, `tailwindcss`, `bashls`, `typos_lsp`
- All LSP keymaps are **buffer-local** (set in `on_attach`)
- Inlay hints are enabled by default with a toggle keymap

**Completion**: `blink.cmp` with Copilot source. Uses super-tab for accept/navigate.

**Formatting**: `conform.nvim` handles all formatting on save. PHP uses `pint` (with LSP fallback), JS/TS/Vue uses `eslint_d` + `prettierd`.

**Diagnostics**: Routed to `trouble.nvim` (not Telescope).

**Debugging**: DAP configured for PHP/Laravel via Xdebug on port 9000 (Laravel Herd compatible). See `nvim/lua/user/plugins/dap.lua`.

## Keybindings Reference

`keys.md` is the source of truth for all keybindings. Update it whenever keymaps change.

## Utility Scripts

- `scripts/t` — tmux session manager; fuzzy-finds projects in `~/Code` (max depth 2)
- `scripts/commit` — AI commit message generator using Claude API; runs on staged diff

## Colorscheme Customizations

`tokyonight.nvim` config (`nvim/lua/user/plugins/tokyonight.lua`) has non-obvious overrides:
- SpellBad underline: bright green `#00f720` (intentional, high contrast)
- Custom git sign colors, Telescope/Floaterm/tab styling

## Language Servers & Tools (Mason-managed)

LSP servers: `lua_ls`, `ts_ls`, `intelephense`, `vue_ls`, `tailwindcss`, `bashls`, `typos_lsp`

Formatters/linters: `pint`, `prettierd`, `eslint_d`, `blade-formatter`, `stylua`, `shfmt`

DAP adapters: `php` (Xdebug)
