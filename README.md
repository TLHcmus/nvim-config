# Neovim config

A small Neovim setup for web, C# and Lua development, built on Neovim's own plugin manager, `vim.pack`.

- **Search and file explorer** in floating windows, with [snacks.nvim](https://github.com/folke/snacks.nvim)
- **Language servers** for JavaScript, TypeScript, HTML, CSS, Tailwind CSS, JSON, YAML, TOML, Dockerfiles, C#, Lua, shell scripts, PostgreSQL and PowerShell, plus ESLint and Oxlint
- **Completion** with [blink.cmp](https://github.com/saghen/blink.cmp)
- **Format on save** that follows each project's own rules, with [conform.nvim](https://github.com/stevearc/conform.nvim)
- **Git review**: change marks and blame with [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), and a tree of changed files with side-by-side diffs with [codediff.nvim](https://github.com/esmuellert/codediff.nvim)
- **Markdown and HTML previews**, in a split with [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) or in the browser with [live-preview.nvim](https://github.com/brianhuster/live-preview.nvim)
- **Highlighting and folding** with Treesitter
- **[Kanagawa](https://github.com/rebelot/kanagawa.nvim)** colors on the terminal's own background

## Requirements

| Needed | For |
|---|---|
| Neovim 0.13 or newer | Developed on 0.14 nightly |
| Git, `curl`, `tar` | Installing plugins and tools |
| [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter/releases) 0.26.1 or newer, and a C compiler | Building the Treesitter parsers |
| [ripgrep](https://github.com/BurntSushi/ripgrep) and [fd](https://github.com/sharkdp/fd) | Searching text and files |
| Node.js with npm | Most language servers and formatters |
| .NET SDK | The C# language server (optional) |
| PowerShell | The PowerShell language server (optional) |
| A [Nerd Font](https://www.nerdfonts.com) | Icons |

## Installation

Back up your current config first, then clone this repo to the folder Neovim reads.

Linux and macOS:

```sh
git clone https://github.com/TLHcmus/nvim-config.git ~/.config/nvim
```

Windows (PowerShell):

```powershell
git clone https://github.com/TLHcmus/nvim-config.git $env:LOCALAPPDATA\nvim
```

Start `nvim` and answer `y` when it asks to install the plugins. Parsers, language servers and formatters then install in the background. Restart Neovim once they are done.

## Keymaps

`Space` is the leader key. Press `<leader>sk` to search all keymaps.

### Search and files

| Keys | Action |
|---|---|
| `<leader>sf` | Search files |
| `<leader>sg` | Search text in all files |
| `<leader>sh` | Search help pages |
| `<leader>sk` | Search keymaps |
| `<leader>sr` | Reopen the last search |
| `<leader><leader>` | Search open buffers |
| `<leader>e` / `<leader>E` | File explorer, floating / in a sidebar |
| `<leader>tm` | Preview Markdown in a split |
| `<leader>tM` | Preview Markdown, HTML, SVG or AsciiDoc in the browser. Press again to stop |

### Code

| Keys | Action |
|---|---|
| `gd` / `gD` | Go to definition / declaration |
| `gr` | Go to references |
| `gi` | Go to implementation |
| `<leader>cd` | Show the full error or warning. Press again to move into the popup, then `q` to close it |
| `:ToggleFormatter` | Turn format on save on or off for this file |

### Git

| Keys | Action |
|---|---|
| `<leader>gs` | Review all changed files |
| `<leader>gl` | Browse past commits and their changes |
| `]c` / `[c` | Next / previous hunk |
| `<leader>hp` | Preview hunk |
| `<leader>hs` / `<leader>hS` | Stage hunk / whole file |
| `<leader>hr` / `<leader>hR` | Discard hunk / all changes in the file |
| `<leader>hb` / `<leader>hB` | Blame line / whole file |
| `<leader>hd` | Compare with the old version, side by side |

In the review tree, `-` stages or unstages a file, a folder or a selection, `S` and `U` do it for all files, `X` discards the unstaged changes of a file, a folder or a selection, and `g?` shows the other keys.

### Editing and windows

| Keys | Action |
|---|---|
| `<C-s>` | Save |
| `<C-a>` | Select all (replaces "add 1 to the number") |
| `<leader>d` | Delete without replacing what you copied, e.g. `<leader>dd` for a line, or on a selection |
| `c`, `C`, `x` | Change text or delete a character without replacing what you copied. `d`, and `x` on a selection, still cut |
| `p` on a selection | Paste over it without losing what you copied, so you can paste it again |
| `J` / `K` on a selection | Move the lines down / up |
| `<Esc>` | Clear the search highlight |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move between windows |
| `<C-Arrow>` | Resize the window |
| `te` | Open a new tab |
| `<Esc><Esc>` in a terminal | Leave terminal mode |

## Structure

```
.
├── init.lua                loads the modules in lua/config/
├── lua/
│   └── config/             options, keymaps, autocommands, plugin build steps
├── plugin/                 one file per feature, loaded automatically
├── after/
│   └── lsp/                settings for a single language server
└── nvim-pack-lock.json     exact plugin versions
```

- Each file in `plugin/` installs and sets up its own plugins, and avoids relying on the others. To remove a feature, delete its file, then remove the plugin with `:lua vim.pack.del({ 'plugin-name' })`.
- To add a language server, add it to `plugin/mason.lua` to install it, and to `plugin/lsp.lua` to turn it on.
- To add a formatter, add it to `plugin/mason.lua` and `plugin/formatting.lua`.

## Updating

| Command | Updates |
|---|---|
| `:lua vim.pack.update()` | Plugins, after showing you the changes. `:write` accepts them, `:quit` cancels |
| `:MasonToolsUpdate` | Language servers and formatters |

## Formatting

Web files (JavaScript, TypeScript, JSON, CSS, HTML, Markdown, YAML) are only formatted if the project has an oxfmt or Prettier config, or an `.editorconfig`. Lua, shell and SQL files are always formatted, and other languages, such as C#, PowerShell, TOML and Dockerfiles, use their language server if it supports formatting.

SQL is formatted as PostgreSQL. For another database, add a `.sql-formatter.json` to the project, e.g. `{ "language": "mysql" }`.
