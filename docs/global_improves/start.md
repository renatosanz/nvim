# Global improvements: keybinds, config, patterns

> **Status (2026-12-11): resolved.** Every finding below has been implemented.
> This file is kept as the historical audit; line numbers refer to the state
> before the fixes.

## What this repo does

`quick.nvim` is a single-user Neovim config (25 Lua files) built on lazy.nvim:
Telescope, Blink completion, native LSP + Mason, gitsigns, oil, treesitter,
origami folding and flash motions. Load assumed is **one person typing
interactively**, so startup ms and keystroke latency both matter. Measured
startup after the lazy-load fix: **~53 ms total**.

The old insert-mode `jk` and the single-key prefix conflicts are gone. What is
left: `timeoutlen` is still the default **1000 ms**, and a few maps still make
`t`, `f`, `g` or a leader sub-key wait before the native command runs.

---

## 1. Keybinds

| # | Current keybind (file:line) | Issue | Possible replacements |
|---|---|---|---|
| 1 | `tj`/`tk`/`tn`/`to` (basics:43–46) | `t` (till-char motion) still waits up to 1 s for a possible `j`/`k`/`n`/`o`, so `t<char>` feels laggy. | **A)** `<leader>tj`/`<leader>tk`/`<leader>tn`/`<leader>to`. **B)** Native `<C-PageDown>`/`<C-PageUp>` for buffers and `<leader>tn` only. **C)** Keep the maps and set `timeoutlen=200`. |
| 2 | `gy` → yank buffer (basics:81) | `g` is a prefix for dozens of native commands (`gg`, `ge`, `gd`, …); every `g` now waits 1 s. | **A)** `<leader>y`. **B)** `<leader>Y`. **C)** Drop it; `:%y` is rare enough to type. |
| 3 | `fd` → terminal (basics:67) | `f` (find-char motion) waits 1 s, and the map calls `:ToggleTerm`, a command **term.nvim does not define** → E492. The real toggle is `<C-t>` (toggleterm:17). | **A)** Delete it. **B)** `<leader>fd` if you still want a mnemonic. |
| 4 | `s` / `S` → Flash (flash:8, flash:16) | Overrides native `s` (substitute char) and `S` (substitute line) in n/x/o. One mis-tap now jumps instead of editing. | **A)** Keep it — accept losing native substitute. **B)** `gs`/`gS` for Flash, native `s`/`S` stay. **C)** `<leader>s` for jump, but `<leader>s` is live grep. |
| 5 | `<C-x>` → `:bd` (basics:68) | Overrides native `<C-x>` (decrement number under cursor) and duplicates `<leader>bd` (basics:50). | **A)** Delete `<C-x>`; keep `<leader>bd`. **B)** Move close to `<leader>x`. **C)** `<C-b>` (loses page-up). |
| 6 | `Q` → `:q!` (basics:97) | One accidental key discards unsaved changes, with no confirmation. | **A)** `<leader>Q`. **B)** Remove it; use `:q!` or native `ZQ`. |
| 7 | `<C-t>` → toggle terminal (toggleterm:17) | Shadows native `<C-t>` (jump back in the tag stack). Low impact, but it is a lost motion. | **A)** `<leader>tt`. **B)** `<C-\>` (also used by terminal escape, check). **C)** Keep it. |
| 8 | `<leader>s` live grep vs `<leader>sr` replace; `<leader>f` format vs `<leader>ff`/`<leader>fr` (telescope:37, basics:86; basics:112, telescope:33–34) | Both parent keys wait 1 s to see if a longer sequence follows. | **A)** Rename leaves: replace → `<leader>R`, find files → `<leader>pf`, oldfiles → `<leader>po`. **B)** Move format to `<leader>F`. **C)** Keep the groups and shorten `timeoutlen`. |
| 9 | `<CR>` = `select_and_accept` in insert (blink:28) | Pressing Enter to start a new line accepts the highlighted completion instead. | **A)** Remove the override; default `C-y` accepts, Enter stays newline. **B)** `<C-l>` accept. **C)** `keymap.preset="super-tab"` if you really want Tab-to-accept. |
| 10 | `<A-1>`…`<A-9>` (bufferline:26–30) | `Alt+digit` is not delivered by many terminals/tmux setups, and the `<Tab>` maps above them are commented out. | **A)** `<leader>1`…`<leader>9`. **B)** Drop them; use `tj`/`tk`. |
| 11 | `Y` → `y$` (basics:74) | Inconsistent with Vim's line operators and leaves the newline behind. | **A)** Leave default `Y`=`yy`. **B)** `yg_` (line without newline). |
| 12 | `<leader><leader>` → grep word (telescope:32) | Two presses of the leader key is slow to type and easy to fumble. | **A)** `<leader>gw`. **B)** `<leader>g*` (or another free leaf). |
| 13 | `<C-s>` → Flash toggle in command mode (flash:40) | `<C-s>` is flow control in many terminals and unreliable on the command line. | **A)** `<leader>ft`. **B)** Drop the toggle. |

---

## 2. Configurations, most important first

1. **`timeoutlen` is still 1000 ms** (nowhere in the config). It turns every prefix map above into a one-second pause. Fix: `vim.opt.timeoutlen = 250` in `lua/basics.lua`. Remove the `t`/`g` maps first, or the delay stays.
2. **Dead `foldexpr` (basics:29).** `nvim_treesitter#foldexpr()` no longer exists in the installed nvim-treesitter (`E117` when evaluated). Origami replaces it with `v:lua.vim.treesitter.foldexpr()` per window. Delete the line.
3. **Double Mason setup (lsp:4 + lsp:36).** `mason.nvim` is declared with `config = true` and `require("mason").setup()` is also called in the LSP config. Pick one.
4. **Possible duplicate LSP on TS files (lsp:38–48).** Mason auto-enables installed servers and `typescript-tools.setup()` is called too. If `ts_ls` is installed, both attach. Exclude `ts_ls` in mason-lspconfig.
5. **`hlsearch=false` (basics:11).** `/` matches stop being highlighted after the search. For text work, `hlsearch=true` plus a `<Esc><Esc>:nohl<CR>` map is friendlier.
6. **Duplicate/obsolete options:** `termguicolors` twice (init:4, basics:14), `background` twice (init:3, gruvbox:10), `hidden=true` (basics:16, always on in modern Neovim), `enabled=true` on gruvbox (gruvbox:4, default). Remove.
7. **`render-markdown` depends on the whole `mini.nvim` suite** (render-markdown:3) just for icons. `mini.icons` is enough — smaller and lighter to load.
8. **`gitsigns` blame runs 100 ms after every cursor move** (gitsigns:9) on every file; raise to ~250 ms to cut background git calls.
9. **LSP stack loads at startup (~4 ms).** `lsp.lua` has no `event`/`cmd`, so it pulls `typescript-tools` and the Mason registry on launch. `event = "BufReadPre"` (or `VeryLazy`) would defer it.
10. **Startup-only utility plugins.** `plenary` (init.lua:2) is only needed by lazy plugins, and `vim-sleuth`/`vim-rhubarb` are not needed before a file loads. Mark `plenary` lazy and give the two vim plugins `event = "VeryLazy"`.
11. **`lazy-lock.json` is still gitignored** (`.gitignore`). You lose reproducible plugin versions; consider committing it.
12. **Commented-out dead code:** bufferline `<Tab>` maps (bufferline:23–25), telescope `<leader>b` (telescope:38), basics split/H-L maps (basics:59–60, 69–70). Delete instead of commenting.

---

## 3. Patterns to DRY up

| Change | Where | Saves |
|---|---|---|
| Merge the two `vim.diagnostic.config` calls into one table | init:15–21 + 23–32 | ~8 lines |
| Replace the 4 `nvim_set_hl` calls with a loop over severities | init:34–37 | ~2 lines |
| Collapse repeated Telescope picker options (`previewer=false, theme="ivy"`) into `defaults`, override the ones that need a previewer | telescope:5–20 | ~8 lines |
| Loop over filetypes sharing `{ "prettierd" }` instead of 7 copies | conform:17–31 | ~7 lines |
| Delete the duplicate `<leader>f` map (basics:112 vs conform:7); keep Conform's and make it n/v | basics:112–121 | ~10 lines |
| Delete duplicate buffer-close map (`<C-x>` vs `<leader>bd`) | basics:50,68 | 1 line |
| Remove commented-out dead maps | bufferline:23–25, telescope:38, basics:59–60/69–70 | ~9 lines |
| Remove the redundant `keys = { "<leader>r" }`; telescope:35 already maps it | smart-open:8 | 1 line |
| Remove the second `mason.setup()` (or the `config = true`) | lsp:4,36 | 1 line |
| `local builtin = require("telescope.builtin")` once | lsp:16–17 | 1 line |
| `local p = require("persistence")` once instead of 4 requires | persistence:8–32 | 2 lines |
| Remove dead `opts = {}` (a separate `config` is provided, so `opts` is ignored) | origami:4 | 1 line |
| Optional: one shared `map` helper module instead of 4 copies | basics:38, bufferline:21, gitsigns:17, lsp:12 | ~6 lines (small gain, adds a file — skip unless it grows) |

Total realistic reduction: **~50 lines**, one heavyweight dependency (mini.nvim suite) removable.

---

**Verdict:** Startup is healthy (~53 ms) and the worst insert-mode stall is gone. Fix next: remove the `t`/`g` prefix maps and set `timeoutlen=250`; then delete the `fd`/`foldexpr` dead code, drop the accidental `Q` force-quit, and stop `<C-x>` from shadowing decrement. After that the config is in good shape.

**Lean:** ~-50 lines, -1 dependency (full mini.nvim) possible.

**Not checked:** actual terminal delivery of `Alt` digits and `<C-s>`, LSP behavior on a real TypeScript project, and whether any local untracked files override these settings.
