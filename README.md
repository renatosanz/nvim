# quick.nvim (personal setup)

A fast, minimal Lua-based Neovim configuration with native LSP intellisense.
It is a personal setup derived from
[albingroen/quick.nvim](https://github.com/albingroen/quick.nvim), extended with
buffer tabs, sessions, terminal tabs, folding, markdown rendering, Flash motions
and recent-file search.

Launch time: **~70 ms** (measured with `nvim --headless --startuptime`).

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
- **Smart formatting**: Conform.nvim with manual format (`<Space>f`) and LSP fallback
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

- [Neovim 0.10 or above](https://neovim.io) (Blink and `vim.treesitter.foldexpr` need it)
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

Install language servers, formatters and linters with `:Mason`. Formatters used
by Conform:

- `prettierd` — JavaScript/TypeScript/JSX/TSX/HTML/JSON/JSONC/CSS/GraphQL/Svelte
- `stylua` — Lua
- `black` — Python
- `rustfmt` — Rust
- `oxfmt` — Markdown
- `djlint` — HTML
- `csskit` — CSS

TypeScript/JavaScript is handled by `typescript-tools.nvim`, so you do not need
to install `typescript-language-server` separately.

## Key Mappings

Leader key is `Space`. `<Space>` below means the leader key.

### Insert and terminal

| Key | Mode | Action |
|---|---|---|
| `<Esc>` | terminal | Exit terminal mode |
| `<C-h/j/k/l>` | terminal | Move to split |
| `<CR>` | insert (completion menu) | Accept completion |

### Files and search (Telescope)

| Key | Action |
|---|---|
| `<Space>ff` | Find files |
| `<Space>s` | Live grep |
| `<Space><Space>` | Grep word under cursor |
| `<Space>z` | Fuzzy find in current buffer |
| `<Space>r` | Recent files (smart-open) |
| `<Space>fr` | Oldfiles |
| `<Space>c` | Resume last search |
| `<Space>d` | Diagnostics |
| `<Space>gb` | Git branches |
| `<Space>gc` | Git commits |
| `-` | Open Oil (parent directory) |
| `<Space>lg` | LazyGit |

### Flash motions

| Key | Mode | Action |
|---|---|---|
| `s` | n/x/o | Jump to a label |
| `S` | n/x/o | Treesitter node jump |
| `r` | o | Remote Flash |
| `R` | o/x | Treesitter search |
| `<C-s>` | command | Toggle Flash search |

### LSP (buffer-local)

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | Go to references |
| `<F2>` | Rename symbol |
| `<Space>.` | Code action |
| `<Space>i` | Add missing imports (TypeScript) |
| `<Space>e` | Show diagnostic float |

### Editing and formatting

| Key | Mode | Action |
|---|---|---|
| `<Space>f` | normal/visual | Format buffer or selection |
| `<Space>w` | normal | Force write |
| `Q` | normal | Quit without saving |
| `<Space>q` | visual | Exit visual mode |
| `<Space>sr` | normal | Search & replace word under cursor |
| `gy` | normal | Yank entire buffer |
| `Y` | normal | Yank to end of line |
| `p` | visual | Paste without losing the register |
| `J` / `K` | visual | Move selection down / up |

### Windows and buffers

| Key | Action |
|---|---|
| `<C-h/j/k/l>` | Move between splits |
| `<C-Up/Down>` | Resize split height |
| `<C-Left/Right>` | Resize split width |
| `<C-w>s` / `<C-w>v` | Split horizontally / vertically (native) |
| `<Space>o` | Close other buffers and splits |
| `<Space>bd` | Delete current buffer |
| `<C-x>` | Close current buffer |
| `tj` / `tk` | Previous / next buffer (`BufferLineCyclePrev/Next`) |
| `tn` | New empty buffer |
| `to` | Close other buffers |
| `<A-1>`…`<A-9>` | Go to buffer by number |
| `<Space>L` | Open Lazy plugin manager |
| `<Space>m` | Open Mason |
| `<Space>?` | Show buffer-local keymaps (which-key) |

### Quickfix

| Key | Action |
|---|---|
| `<Space>j` | Next quickfix item |
| `<Space>k` | Previous quickfix item |

### Git (Gitsigns)

| Key | Action |
|---|---|
| `]c` / `[c` | Next / previous hunk |
| `<Space>hs` | Stage hunk (or selection) |
| `<Space>hr` | Reset hunk (or selection) |
| `<Space>hS` | Stage buffer |
| `<Space>hu` | Undo stage hunk |
| `<Space>hR` | Reset buffer |
| `<Space>hp` | Preview hunk |
| `<Space>hb` | Blame line (full) |
| `<Space>hd` | Diff this |
| `<Space>hD` | Diff against previous commit |
| `<Space>tb` | Toggle current-line blame |
| `<Space>td` | Toggle deleted lines |
| `ih` | Select hunk (operator/visual) |

### Sessions (persistence.nvim)

| Key | Action |
|---|---|
| `<Space>qs` | Restore session for current directory |
| `<Space>qS` | Select a session |
| `<Space>ql` | Restore last session |
| `<Space>qd` | Do not save current session on exit |

### Terminal (term.nvim)

| Key | Mode | Action |
|---|---|---|
| `<C-t>` | n/t | Toggle floating terminal (writes modified buffers first) |
| `<Space>++` | terminal | New terminal tab |
| `}` / `{` | terminal | Next / previous terminal tab |

## Next / TODO

Pending improvements, most important first. Details and options are in
[`docs/global_improves/start.md`](docs/global_improves/start.md).

- [ ] **Remove the remaining keystroke timeouts.** `tj`/`tk`/`tn`/`to`, `fd` and
      `gy` are still installed as mappings, so pressing `t`, `f` and `g` waits
      for `timeoutlen` before the native motion runs. Move them under the leader
      key, and set `timeoutlen = 250` in `lua/basics.lua` (still unset).
- [ ] **Delete dead maps/config.** `fd` still calls `:ToggleTerm`
      (`lua/basics.lua:67`), which term.nvim does not define; the terminal now
      uses `<C-t>`. `nvim_treesitter#foldexpr()`
      (`lua/basics.lua:29`) no longer exists and is overridden by Origami.
      Bufferline's commented `<Tab>`/`<S-Tab>` maps can go.
- [ ] **Fix duplicate maps.** `<Space>f` format is defined twice
      (`lua/basics.lua:114` and `lua/plugins/conform.lua:7`) and buffer close
      twice (`<Space>bd` and `<C-x>`, the latter also shadows Vim's decrement).
- [ ] **DRY the config.** Merge the two `vim.diagnostic.config` calls, loop the
      diagnostic highlight resets, move shared Telescope picker options into
      `defaults`, loop the `prettierd` formatter entries, and reuse a local
      `telescope.builtin` / `persistence` require.
- [ ] **Avoid duplicate TypeScript LSP.** Mason can auto-enable `ts_ls` while
      `typescript-tools.nvim` is also attached; exclude `ts_ls`.
- [ ] **Trim the markdown dependency.** `render-markdown` depends on the whole
      `mini.nvim` suite; `mini.icons` is enough.
- [ ] **Update the lockfile policy.** `lazy-lock.json` is gitignored; commit it
      to keep plugin versions reproducible.

## Credits

Based on [albingroen/quick.nvim](https://github.com/albingroen/quick.nvim).
