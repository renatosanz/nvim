# quick.nvim (personal setup)

A fast, minimal Lua-based Neovim configuration with native LSP intellisense.
It is a personal setup derived from
[albingroen/quick.nvim](https://github.com/albingroen/quick.nvim), extended with
buffer tabs, sessions, terminal tabs, folding, markdown rendering, Flash motions
and recent-file search.

Launch time: **~41 ms** (measured with `nvim --headless --startuptime`).

- [What is this?](#what-is-this)
- [Key Features](#key-features)
- [Plugins](#plugins)
- [Prerequisites](#prerequisites)
- [Setup](#setup)
- [Key Mappings](#key-mappings)
- [Next / TODO](#next--todo)
- [Credits](#credits)

## What is this?

This is a personal Neovim configuration written in Lua. It uses modern plugins
(Treesitter, Telescope, Blink, Oil, Gitsigns, Flash) and the native Neovim LSP,
with Mason for installing language servers, formatters and linters. It aims to
stay fast and small while covering everyday coding: completion, formatting on
demand, fuzzy finding, git hunks, file browsing, sessions and a floating terminal.

## Key Features

- **Fast completion**: Blink.cmp with Rust-based fuzzy matching
- **LSP integration**: native Neovim LSP with Mason for server management
- **Smart formatting**: Conform.nvim formatter configuration
- **Git integration**: Gitsigns for blame, diff and hunk management
- **Fuzzy finding**: Telescope with the Ivy theme, plus smart recent-file search
- **Motions**: Flash for jump-to-label navigation and Treesitter selection
- **File navigation**: Oil.nvim for buffer-like file editing, Bufferline for tabs
- **Smart editing**: auto-pairs, auto-tags, context-aware commenting, surround
- **Folding**: nvim-origami with Treesitter/LSP folds and auto-fold of imports
- **Sessions**: persistence.nvim for per-directory session restore
- **Terminal**: term.nvim floating terminal with multiple terminal tabs
- **Markdown**: render-markdown for in-buffer rendering
- **Minimal UI**: Gruvbox (transparent), Which-key for discoverable keymaps

## Plugins

- [blink.cmp](https://github.com/saghen/blink.cmp) - Completion with LSP support
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) - Buffer/tab line
- [conform.nvim](https://github.com/stevearc/conform.nvim) - Formatter plugin
- [flash.nvim](https://github.com/folke/flash.nvim) - Jump-to-label motions
- [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) - Snippets
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) - Git decorations
- [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) - Colorscheme
- [lazygit.nvim](https://github.com/kdheepak/lazygit.nvim) - LazyGit integration
- [mason.nvim](https://github.com/williamboman/mason.nvim) - Package manager
- [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim) - Mason/LSP bridge
- [nvim-autopairs](https://github.com/windwp/nvim-autopairs) - Auto-close pairs
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configuration
- [nvim-origami](https://github.com/chrisgrieser/nvim-origami) - Better folding
- [nvim-surround](https://github.com/kylechui/nvim-surround) - Surround operations
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Parsing/highlighting
- [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) - Auto-close HTML/JSX tags
- [nvim-ts-context-commentstring](https://github.com/JoosepAlviste/nvim-ts-context-commentstring) - Context-aware comments
- [oil.nvim](https://github.com/stevearc/oil.nvim) - File explorer
- [persistence.nvim](https://github.com/folke/persistence.nvim) - Session management
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) - Lua utility library
- [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) - Markdown rendering
- [smart-open.nvim](https://github.com/danielfalk/smart-open.nvim) - Smart recent files
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) - Fuzzy finder
- [term.nvim](https://github.com/kessejones/term.nvim) - Floating terminal
- [typescript-tools.nvim](https://github.com/pmizio/typescript-tools.nvim) - TypeScript support
- [vim-rhubarb](https://github.com/tpope/vim-rhubarb) - GitHub integration
- [vim-sleuth](https://github.com/tpope/vim-sleuth) - Auto-detect indentation
- [which-key.nvim](https://github.com/folke/which-key.nvim) - Keybinding popup

## Prerequisites

- [Neovim 0.11 or above](https://neovim.io) (built-in LSP keymaps, Blink, `vim.treesitter.foldexpr`)
- [Git](https://git-scm.com/)
- [ripgrep](https://github.com/BurntSushi/ripgrep) for Telescope live grep
- [Node.js](https://nodejs.org/) for many LSP servers and formatters
- A [Nerd Font](https://www.nerdfonts.com/) for icons (recommended)

Recommended terminal: [Ghostty](https://ghostty.org/).

## Setup

Clone into your Neovim config directory:

    git clone https://github.com/renatosanz/nvim.git ~/.config/nvim

Then install plugins:

    nvim

    :Lazy sync

Mason installs `stylua`, `oxfmt`, `rust-analyzer` and `clangd` automatically on
startup. Other packages can be installed with `:Mason`. Formatters used by
Conform:

- `oxfmt` — JavaScript/TypeScript/JSX/TSX/HTML/JSON/JSONC/CSS/GraphQL/Markdown/Svelte
- `stylua` — Lua
- `black` — Python
- `rustfmt` — Rust
- `djlint` — HTML
- `csskit` — CSS

Svelte and Astro formatting is Prettier-backed in Oxfmt, so install `prettier`
if you need those filetypes.

TypeScript/JavaScript is handled by `typescript-tools.nvim`, so you do not need
to install `typescript-language-server` separately.

## Key Mappings

`Space` is the leader key. `<Space>` below means the leader key.

### Custom mappings

These are defined in this config; everything after this section comes from the
plugins or from Neovim itself.

| Key | Mode | Action |
|---|---|---|
| `<Space>w` | normal | Force write |
| `<Space>e` | normal | Show diagnostic float |
| `<Space>L` | normal | Open Lazy |
| `Q` | normal | Quit without saving |
| `p` | visual | Paste without overwriting the register |

Buffers and quickfix:

| Key | Action |
|---|---|
| `tj` / `tk` | Previous / next buffer |
| `tn` | New empty buffer |
| `to` | Close other buffers |
| `<Space>o` | Close other buffers and splits |
| `<Space>bd` | Delete current buffer |
| `<Space>j` / `<Space>k` | Next / previous quickfix item |

Files and search:

| Key | Action |
|---|---|
| `<Space>z` | Fuzzy find in current buffer |
| `<Space>s` | Live grep |
| `<Space>d` | Diagnostics |
| `<Space>gb` / `<Space>gc` | Git branches / commits |
| `<Space>g*` | Grep word under cursor |
| `<Space>pf` / `<Space>po` | Find files / old files |
| `<Space>c` | Resume last search |
| `<Space>lg` | LazyGit |
| `-` | Open Oil |
| `<Space>?` | Show buffer-local keymaps |

Flash:

| Key | Mode | Action |
|---|---|---|
| `s` | n/x/o | Jump to a label |
| `S` | n/x/o | Treesitter node jump |
| `r` | o | Remote Flash |
| `R` | o/x | Treesitter search |
| `<C-s>` | command | Toggle Flash search |

Gitsigns:

| Key | Action |
|---|---|
| `]c` / `[c` | Next / previous hunk |
| `<Space>hs` | Stage hunk (or selection) |
| `<Space>hr` | Reset hunk (or selection) |
| `<Space>hS` / `<Space>hu` / `<Space>hR` | Stage / undo stage / reset buffer |
| `<Space>hp` | Preview hunk |
| `<Space>hb` | Blame line (full) |
| `<Space>hd` / `<Space>hD` | Diff this / against previous commit |
| `<Space>tb` / `<Space>td` | Toggle line blame / deleted lines |
| `ih` | Select hunk (operator/visual) |

Sessions and terminal:

| Key | Mode | Action |
|---|---|---|
| `<Space>qs` | normal | Restore session for current directory |
| `<Space>qS` | normal | Select a session |
| `<Space>ql` | normal | Restore last session |
| `<Space>qd` | normal | Do not save current session on exit |
| `<C-t>` | n/t | Toggle floating terminal |
| `<Space>++` / `}` / `{` | terminal | New / next / previous terminal tab |

### Completion (Blink)

| Key | Mode | Action |
|---|---|---|
| `<C-Space>` | insert | Show menu, docs, or hide docs |
| `<C-n>` / `<C-p>` | insert | Select next / previous item |
| `<C-y>` | insert | Accept the selected item |
| `<C-e>` | insert | Cancel the menu |
| `<Tab>` / `<S-Tab>` | insert | Select next / previous item |
| `<C-k>` | insert | Show / hide signature help |
| `<C-b>` / `<C-f>` | insert | Scroll documentation up / down |

### Surround (nvim-surround)

| Key | Mode | Action |
|---|---|---|
| `<C-g>s` / `<C-g>S` | insert | Add a pair around the cursor / on new lines |
| `ys` / `yss` | normal | Add a pair around a motion / the current line |
| `yS` / `ySS` | normal | Same, on new lines |
| `ds` | normal | Delete a pair |
| `cs` / `cS` | normal | Change a pair / change on new lines |
| `S` / `gS` | visual | Add a pair around the selection / on new lines |

### Folding (nvim-origami)

| Key | Mode | Action |
|---|---|---|
| `h` / `^` | normal | Move left; close a fold at the start of the line |
| `l` / `$` | normal | Move right; open a folded line |

### LSP (Neovim built-in defaults)

| Key | Mode | Action |
|---|---|---|
| `K` | normal | Hover documentation |
| `grn` | normal | Rename symbol |
| `gra` | normal | Code action |
| `grr` | normal | References |
| `gri` | normal | Implementation |
| `grt` | normal | Type definition |
| `gO` | normal | Document symbols |
| `<C-s>` | insert | Signature help |

### Formatting (Conform)

| Key | Mode | Action |
|---|---|---|
| `<Space>f` | n/v | Format the buffer or the selection |

### Oil (inside the Oil buffer)

| Key | Action |
|---|---|
| `g?` | Show help |
| `<CR>` | Open entry |
| `<C-s>` / `<C-h>` / `<C-t>` | Open in vertical / horizontal split / tab |
| `<C-p>` | Preview |
| `<C-c>` | Close Oil |
| `<C-l>` | Refresh |
| `-` | Go to parent directory |
| `_` | Open current working directory |
| `` ` `` / `g~` | Change directory / change tab directory |
| `gs` | Change sort |
| `gx` | Open externally |
| `g.` | Toggle hidden files |
| `g\` | Toggle trash |

### Command-only plugins

Mason is command-only: use `:Mason`. Conform also exposes `:ConformInfo`.

## Next / TODO

The findings in [`docs/global_improves/start.md`](docs/global_improves/start.md)
are resolved: `timeoutlen` is set, dead and duplicate config is gone, the LSP
stack loads lazily, and `lazy-lock.json` is committed.

## Credits

Based on [albingroen/quick.nvim](https://github.com/albingroen/quick.nvim).
