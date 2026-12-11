# Global improvements: keybinds, config, patterns

## What this repo does

`quick.nvim` is a single-user Neovim config (24 Lua files) built on lazy.nvim: Telescope, Blink completion, native LSP + Mason, gitsigns, oil, treesitter, origami folding. Load assumed is **one person typing interactively**, so startup ms and keystroke latency both matter. Measured startup: **~70 ms total**. No files were changed for this report.

**Root cause of the "timeouts while writing":** insert-mode `jk` and a cluster of two-letter normal-mode maps make Neovim wait `timeoutlen` (**default 1000 ms**) before deciding whether a key starts a mapping. Every `j` typed in insert mode stalls 1 s; every `s`, `v`, `t`, `f`, `q`, `y` stalls in normal mode, and several native commands stop working.

---

## 1. Keybinds

| # | Current keybind (file:line) | Issue | Possible replacements |
|---|---|---|---|
| 1 | `jk` → `<Esc>` insert (basics:39) | **Worst offender.** Every `j` typed waits up to 1 s for a possible `k`; breaks flow on any word with "j" (object, javascript, json). | **A)** Delete it — use `<Esc>` or `<C-[>` (zero delay, native). **B)** Keep it but set `timeoutlen=200` (still a small stall). **C)** Move exit to a single non-text key like `<C-;>` / `<C-l>`. |
| 2 | `sp` → `:sp` (basics:44) | Makes `s` wait 1 s and breaks the native `s` substitute command. Duplicates `<leader>sh` (basics:60). | **A)** Delete; use native `<C-w>s`. **B)** Delete; keep existing `<leader>sh`. **C)** Move to `<leader>-`. |
| 3 | `vs` → `:vs` (basics:49) | `v` is the prefix for visual mode: pressing `v` waits 1 s before selecting. Duplicates `<leader>sv` (basics:59). | **A)** Delete; use native `<C-w>v`. **B)** Keep only `<leader>sv`. **C)** `<leader>\|`. |
| 4 | `tj`/`tk`/`tn`/`to` (basics:45–48) | `t` (till-char motion) now waits 1 s and `t<char>` is unusable. | **A)** Native `gt`/`gT` for next/prev tab. **B)** `<leader>tn`/`<leader>tk`. **C)** `<C-PageDown>`/`<C-PageUp>`. |
| 5 | `fd` → terminal (toggleterm:7, also dead in basics:67) | `f` (find-char motion) waits 1 s. basics:67 calls `:ToggleTerm`, a command **term.nvim does not define** → E492. | **A)** `<C-t>` (single key). **B)** `<leader>t`. **C)** Keep `fd` only in `t` (terminal) mode. Delete basics:67. |
| 6 | `qs`/`qS`/`ql`/`qd` (persistence:8–37) | `q` is macro-record; every `q` waits 1 s and recording macros becomes painful. | **A)** `<leader>qs`/`<leader>qS`/`<leader>ql`/`<leader>qd`. **B)** `<leader>ps` group. |
| 7 | `yag` (basics:80) | `y` operator waits 1 s for the `a`/`g` continuation. | **A)** `<leader>y`. **B)** `gy`. **C)** Drop it (rarely used). |
| 8 | `<C-w>` → `:bd` (basics:68) | **Destroys the whole `<C-w>` window prefix**: `<C-w>s/v/o/=/x/q` all break. | **A)** `<leader>bd`. **B)** `<leader>x`. **C)** `<C-q>` (if your terminal sends it). |
| 9 | `<CR>` → `:` (basics:83) | Overrides native `<CR>` (first non-blank; jump in quickfix/help). Saves zero keys — `:` is already one key. | **A)** Delete; use `:`. **B)** `<leader>;`. |
| 10 | `H`→`^`, `L`→`$` (basics:69–70) | Removes `H`/`M`/`L` screen jumps and clashes with origami's `^`/`$` handling. | **A)** Native `0`/`$`. **B)** `gh`/`gl` (Helix-style). **C)** `<Home>`/`<End>`. |
| 11 | `<C-S>` → `/` (basics:43) | Many terminals never deliver `Ctrl-S` (flow control / identical to nothing). | **A)** Delete; use `/`. **B)** `<leader>/`. **C)** `<F3>`. |
| 12 | `<leader>w` grep vs `<leader>ww` write; `<leader>s` vs `<leader>sr/sv/sh`; `<leader>f` vs `<leader>ff/fr`; `<leader>l` vs `<leader>lg` | Each parent key now waits 1 s to see if a longer sequence follows. | **A)** Rename leaves: write → `<leader>W`, format → `<leader>F`, Lazy → `<leader>L`. **B)** Drop the parent maps and use distinct groups (`<leader>g` for grep, `<leader>p` for plugins). |
| 13 | `<CR>` = `select_and_accept` in insert (blink:28) | Pressing Enter to start a new line silently accepts the highlighted completion — it edits your text mid-writing. | **A)** Remove the override; default `C-y` accepts, `Enter` stays newline. **B)** `<C-l>` accept. **C)** `keymap.preset="super-tab"` if you truly want Tab-to-accept. |
| 14 | Bufferline `<Tab>`/`<S-Tab>` (bufferline:23–24) | `<Tab>` in normal mode is jumplist-forward; overriding it breaks that motion. | **A)** `]b`/`[b`. **B)** `<S-l>`/`<S-h>`. **C)** `<C-PageDown>`/`<C-PageUp>`. |
| 15 | `<A-1>`…`<A-9>` (bufferline:26–30) | `Alt+digit` is not delivered by many terminals/tmux setups. | **A)** `<leader>1`…`<leader>9`. **B)** Drop it; use `<leader>b` (Telescope buffers). |
| 16 | `<leader>¿` format (conform:7) | Requires typing an inverted `¿`; duplicates the existing `<leader>f` format map (basics:116). | **A)** Delete; keep `<leader>f`. **B)** `<leader>F`. |
| 17 | `<leader>b` → `Telescope buffers<cr> <esc> <cr>` (telescope:38) | Stray `<esc> <cr>` after the command does nothing useful and can re-trigger keys. | **A)** `<cmd>Telescope buffers<cr>` only. **B)** Add `theme=ivy` explicitly. |
| 18 | `Y` → `y$` (basics:74) | Inconsistent with Vim's `yy`-style line operators and leaves the newline behind. | **A)** Leave default `Y`=`yy`. **B)** `yg_` (line without newline). |

---

## 2. Configurations, most important first

1. **`timeoutlen` is unset (1000 ms).** No `timeoutlen`/`ttimeoutlen` anywhere. This is what turns every prefix map above into a one-second pause. Fix: `vim.opt.timeoutlen = 250` (and optionally `vim.opt.ttimeout = true`, `ttimeoutlen = 10`). Do this *after* removing the conflicting single-key maps.
2. **Crash/data-loss risk: `swapfile=false`, `backup=false`, `writebackup=false`** (basics:17–20). A crash or failed write loses the buffer. Fix: `swapfile=true` (default) or at least `writebackup=true`.
3. **Telescope loaded at startup (~18–24 ms).** `smart-open.lua` has no `event`/`keys`/`cmd`, so its `config` pulls Telescope + extensions on launch. Fix: `event = "VeryLazy"` or `keys = { "<leader>r" }`. Biggest single startup win.
4. **Dead `foldexpr` (basics:28).** `nvim_treesitter#foldexpr()` no longer exists in the installed nvim-treesitter (`E117` when evaluated). Origami already overrides it to `v:lua.vim.treesitter.foldexpr()` per window, so this line is dead. Delete it.
5. **`render-markdown` loads at startup (~6 ms)** (render-markdown.lua) though it's markdown-only. Fix: `ft = "markdown"`.
6. **`list=true` with no `listchars`** (basics:21). Default shows `^I` and `$` everywhere — noisy when writing prose. Fix: `listchars = { tab="» ", trail="·", extends="›", precedes="‹" }` or `list=false`.
7. **`signcolumn="yes"` always** (basics:15). Reserves gutter width even in plain text. Fix: `auto`.
8. **Duplicate/obsolete options:** `termguicolors` set twice (init:4, basics:14), `background` twice (init:3, gruvbox:10), `vim.opt.hidden=true` (basics:16, always on in modern Neovim), `enabled=true` on gruvbox (gruvbox:4, default). Remove.
9. **`hlsearch=false`** (basics:11): `/` matches stop being highlighted after the search, only while typing. For text work, `hlsearch=true` + `<Esc><Esc>:nohl<CR>` is friendlier.
10. **Possible duplicate LSP on TS files:** masonry auto-enables installed servers *and* `typescript-tools.setup()` is called (lsp:36–48). If `ts_ls` is installed, both attach. Fix: exclude `ts_ls` in mason-lspconfig, or use only one.
11. **`render-markdown` depends on the whole `mini.nvim` suite** just for icons (render-markdown.lua:3). Use `mini.icons` instead — smaller and faster to load.
12. **`gitsigns` blame runs 100 ms after every cursor move** (gitsigns:9) on every file; raise to ~250 ms to cut background git calls while moving the cursor.
13. **Docs drift:** README documents `<C-S>` as search-and-replace, `<Space>rn` rename, `sp`/`vs`, etc., which no longer match the code. Update or delete the section.
14. **`lazy-lock.json` is gitignored** (`.gitignore`). You lose reproducible plugin versions; consider committing it.

---

## 3. Patterns to DRY up

| Change | Where | Saves |
|---|---|---|
| Delete duplicate format mapping; keep only `<leader>f` | conform:7–15 vs basics:116–125 | ~9 lines |
| Delete duplicate split maps; keep `<leader>sh`/`<leader>sv` | basics:44,49 vs basics:59,60 | 2 lines |
| Delete dead `fd`→`:ToggleTerm` map (wrong plugin, overwritten by toggleterm spec) | basics:67 | 1 line |
| Merge `to` and `<leader>o` (both close other tabs/splits) | basics:48,52 | 1 line |
| Merge the two `vim.diagnostic.config` calls into one table | init:15–21 + 23–32 | ~8 lines |
| Replace the 4 `nvim_set_hl` calls with a loop over severities | init:34–37 | ~2 lines |
| Collapse repeated Telescope picker options (`previewer=false, theme="ivy"`) into `defaults`, override the 3 that need a previewer | telescope:5–20 | ~8 lines |
| Loop over filetypes sharing `{ "prettierd" }` instead of 7 copies | conform:17–32 | ~7 lines |
| `local builtin = require("telescope.builtin")` once | lsp:16–17 | 1 line |
| `local p = require("persistence")` once instead of 4 requires | persistence:8–37 | 2 lines |
| Remove dead `opts = {}` (a separate `config` is provided, so `opts` is ignored) | origami:4 | 1 line |
| Optional: one shared `map` helper module instead of 4 copies | basics:38, bufferline:21, gitsigns:17, lsp:12 | ~6 lines (small gain, adds a file — skip unless it grows) |

Total realistic reduction: **~35–40 lines**, one heavyweight dependency (mini.nvim suite) removable.

---

**Verdict:** The config is small and readable, but the keybind layer fights native Vim and causes the exact pauses you feel. Fix in this order: delete insert `jk` → remove the `s`/`v`/`t`/`f`/`q`/`y`/`<C-w>` prefix maps → set `timeoutlen=250` → fix swapfile. Startup is already okay (~70 ms); the smart-open spec is the only easy 20 ms win.

**Lean:** ~-38 lines, -1 dependency (full mini.nvim) possible.

**Not checked:** actual terminal delivery of `Alt`/`Ctrl-S`, LSP behavior on a real TypeScript project, and whether any custom local (untracked) files override these settings.

--- 

