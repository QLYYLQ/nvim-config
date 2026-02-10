# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a LazyVim-based Neovim configuration. LazyVim is a Neovim setup powered by lazy.nvim that provides sensible defaults and a modular plugin architecture.

## Architecture

**Entry Point**: `init.lua` bootstraps lazy.nvim and sets leader keys (Space for leader, Space for localleader in init.lua but backslash in options.lua)

**Configuration Structure**:
- `lua/config/` - Core configuration files (auto-loaded by LazyVim)
  - `lazy.lua` - lazy.nvim setup and plugin spec imports
  - `options.lua` - Vim options
  - `keymaps.lua` - Custom keymaps (loaded on VeryLazy event)
  - `autocmds.lua` - Autocommands (loaded on VeryLazy event)
- `lua/plugins/` - Plugin specs (all files auto-imported by lazy.nvim)
- `lua/lib/` - Custom modules (not auto-loaded)
- `colors/` - Custom colorschemes

**Plugin Pattern**: Each file in `lua/plugins/` returns a table (or list of tables) conforming to lazy.nvim spec format. To disable a LazyVim default plugin, return `{ "plugin/name", enabled = false }`.

## Key Customizations

**Colorscheme**: Custom "ayanami" theme (`colors/ayanami.lua`) - a light theme inspired by Evangelion's Rei Ayanami/Unit-00 color palette

**LSP Configuration** (`lua/plugins/lsp.lua`, `lua/plugins/lsp-setting.lua`):
- Python: pyright and ruff enabled by default
- Markdown: marksman with custom root_dir detection (falls back to file directory)
- ltex_plus: configured for manual enable (grammar/spell checking)

**Treesitter** (`lua/plugins/treesitter_stable.lua`): Auto-install disabled for stability; parsers installed: lua, vim, vimdoc, query, python, bash, json, markdown, yaml, toml

**Notable Plugins**:
- `agentic.nvim` - Claude Code integration via ACP with native chat sidebar + diff preview (see Claude Code section below)
- `multicursor.nvim` - Multi-cursor editing (Alt+j/k to add cursors, `<leader>m*` for match-based operations)
- `yazi.nvim` - File manager integration (`<leader>-` current file, `<leader>fw` cwd, `<C-up>` toggle)
- `vimtex` - LaTeX editing with Zathura viewer
- `glow.nvim` - Markdown preview (`:Glow` command)

**Linting** (`lua/plugins/linting.lua`): markdownlint disabled for markdown files

**Icons** (`lua/plugins/mini-icons.lua`): mini.icons 使用 Material Design 系列图标，部分字符在 UbuntuMono Nerd Font 中不支持。已覆盖 `uv.lock`、`pyproject.toml`、`.gitignore` 使用 devicons 系列字符（与 eza 一致）

**Proxy** (`lua/config/lazy.lua`): 配置了 `http://127.0.0.1:7890` 代理用于 git 克隆插件

**Plugin Updates** (`lua/config/lazy.lua`): `checker.enabled = false` 禁用了插件自动更新检查

## Claude Code 快捷键

Uses `agentic.nvim` (`carlos-algms/agentic.nvim`) with Agent Client Protocol (ACP) for native Claude Code integration. Auth reuses existing `claude /login` session.

**Panel Controls**:
- `<leader>ac` - Toggle Claude panel
- `<leader>af` - Focus/Open Claude
- `<leader>aq` - Close Claude

**Layout**:
- `<leader>al` - Rotate layout (right ↔ bottom)

**Context**:
- `<leader>ab` - Add current buffer to Claude (normal mode)
- `<leader>ab` - Add selection to Claude (visual mode)
- `<leader>ap` - Post to Claude and focus

**Session Management**:
- `<leader>aor` - Restore previous session
- `<leader>aN` - New Claude session

**Generation**:
- `<leader>aS` - Stop generation

**Note**: Diff accept/reject is handled by agentic.nvim's built-in UI.

## Snacks Explorer/Picker 快捷键

- `<leader>e` - 打开 Explorer
- `I` - 在 Explorer 中切换显示 git ignored 文件
- `H` - 在 Explorer 中切换显示 hidden 文件
- `Alt+i` - 在 `<leader><leader>` 搜索时切换显示 ignored 文件

## Working with This Config

When modifying plugin configurations:
1. Create/edit a file in `lua/plugins/` - it will be auto-loaded
2. To override LazyVim defaults, use the same plugin name and merge opts
3. Use `opts = function(_, opts)` pattern to extend rather than replace default options

LazyVim documentation: https://lazyvim.github.io/
