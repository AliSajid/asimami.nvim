# Neovim Keymap Cheatsheet

This document consolidates all keybindings defined in your custom Neovim configuration, grouped by purpose and mode.

---

## General / Utility
| Mode | Key | Description | Command |
|------|-----|-------------|---------|
| n/v | `;` | Enter command‑mode without Shift | `:` |
| v | `>` | Indent visual selection and re‑select | `>gv` |
| n | `<Esc>` | Clear search highlights | `:nohlsearch<CR>` |
| t | `<Esc><Esc>` | Exit terminal mode (Ctrl‑\ Ctrl‑n) | `<C-\><C-n>` |
| n | `<left>` | Prompt to use `h` for left movement | `echo "Use h to move!!"<CR>` |
| n | `<right>` | Prompt to use `l` for right movement | `echo "Use l to move!!"<CR>` |
| n | `<up>` | Prompt to use `k` for up movement | `echo "Use k to move!!"<CR>` |
| n | `<down>` | Prompt to use `j` for down movement | `echo "Use j to move!!"<CR>` |
| n | `<LEADER>iT` | Insert current timestamp | `utils.insertTimestamp` |
| n | `<LEADER>it` | Insert current time | `utils.insertTime` |
| n | `<LEADER>id` | Insert current date | `utils.insertDate` |
| n | `<LEADER>vv` | Launch Vivify preview | `<PLUG>:Vivify` |
| n | `<LocalLeader>rdt` | Load R devtools in console | `require("r.send").cmd("library(devtools)")` |
| n | `<leader>ch` | Open cheatsheet | `:Cheatsheet<CR>` |
| n | `<leader>q` | Show diagnostic quickfix list | `vim.diagnostic.setloclist` |

---

## Window / Split Navigation
| Mode | Key | Description |
|------|-----|-------------|
| n | `<C-h>` | Focus left window, or the WezTerm pane beyond it | `smart-splits.move_cursor_left` |
| n | `<C-l>` | Focus right window, or the WezTerm pane beyond it | `smart-splits.move_cursor_right` |
| n | `<C-j>` | Focus lower window, or the WezTerm pane beyond it | `smart-splits.move_cursor_down` |
| n | `<C-k>` | Focus upper window, or the WezTerm pane beyond it | `smart-splits.move_cursor_up` |

---

## Git (gitsigns.nvim)
| Mode | Key | Description |
|------|-----|-------------|
| n | `]c` | Next hunk (or diff) | `gitsigns.nav_hunk 'next'` |
| n | `[c` | Previous hunk (or diff) | `gitsigns.nav_hunk 'prev'` |
| v/n | `<leader>hs` | Stage hunk / buffer | `gitsigns.stage_hunk` |
| v/n | `<leader>hr` | Reset hunk / buffer | `gitsigns.reset_hunk` |
| n | `<leader>hS` | Stage entire buffer | `gitsigns.stage_buffer` |
| n | `<leader>hR` | Reset entire buffer | `gitsigns.reset_buffer` |
| n | `<leader>hp` | Preview hunk | `gitsigns.preview_hunk` |
| n | `<leader>hi` | Inline preview of hunk | `gitsigns.preview_hunk_inline` |
| n | `<leader>hb` | Full blame line | `gitsigns.blame_line { full = true }` |
| n | `<leader>hd` | Diff against index | `gitsigns.diffthis` |
| n | `<leader>hD` | Diff against last commit | `gitsigns.diffthis '@'` |
| n | `<leader>hQ` | Quickfix list (all files) | `gitsigns.setqflist 'all'` |
| n | `<leader>hq` | Quickfix list (current file) | `gitsigns.setqflist` |
| n | `<leader>tb` | Toggle blame line | `gitsigns.toggle_current_line_blame` |
| n | `<leader>tw` | Toggle word diff | `gitsigns.toggle_word_diff` |
| o/x | `ih` | Text object for current hunk | `gitsigns.select_hunk` |

---

## R (R‑nvim)
| Mode | Key | Description |
|------|-----|-------------|
| n (buffer‑local) | `<Enter>` | Send line to R console | `<Plug>RDSendLine` |
| v (buffer‑local) | `<Enter>` | Send selection to R console | `<Plug>RSendSelection` |
| n (buffer‑local) | `<LocalLeader>rd` | Generate roxygen skeleton for current function | `<Plug>Roxygenize` |

---

## Telescope (telescope.nvim)
| Mode | Key | Description |
|------|-----|-------------|
| n | `<leader>sh` | Search help tags | `builtin.help_tags` |
| n | `<leader>sk` | Search keymaps | `builtin.keymaps` |
| n | `<leader>sf` | Find files | `builtin.find_files` |
| n | `<leader>ss` | Builtin picker | `builtin.builtin` |
| n | `<leader>sw` | Grep current word | `builtin.grep_string` |
| n | `<leader>sg` | Live grep all files | `builtin.live_grep` |
| n | `<leader>sd` | Search diagnostics | `builtin.diagnostics` |
| n | `<leader>sr` | Resume last picker | `builtin.resume` |
| n | `<leader>s.` | Recent files (.) | `builtin.oldfiles` |
| n | `<leader><leader>` | List buffers | `builtin.buffers` |
| n | `<leader>su` | Undo history | `:Telescope undo<CR>` |
| n | `<leader>/` | Fuzzy search current buffer | `builtin.current_buffer_fuzzy_find` |
| n | `<leader>s/` | Live grep open files | `builtin.live_grep { grep_open_files = true }` |
| n | `<leader>sag` | Live grep all files (hidden excluded) | `builtin.live_grep { prompt_title='Live Grep in all files', additional_args={'--hidden','--glob=!.git/'} }` |
| n | `<leader>sn` | Find Neovim config files | `builtin.find_files { cwd = vim.fn.stdpath('config') }` |
| n | `<leader>pf` | Mini.pick file picker | `require('mini.pick').file{}` |
| n | `<leader>pb` | Mini.pick buffer picker | `require('mini.pick').buffer{}` |
| n | `<leader>pd` | Mini.pick diagnostic picker | `require('mini.pick').diagnostic{}` |

---

## Mini (mini.nvim) – Comment toggles
| Mode | Key | Description |
|------|-----|-------------|
| n | `<leader>mc` | Toggle comment for current line | `require('mini.comment').comment` |
| v | `<leader>mc` | Toggle comment for selected lines | `require('mini.comment').comment_line` |

---

## Miscellaneous
- **Split behavior**: New splits open to the right (`splitright`) and below (`splitbelow`).
- **Incremental command preview**: `opt.inccommand = 'split'` shows live substitution preview.
- **Mouse support**: Enabled globally (`mouse = 'a'`).

---

Feel free to add or modify keybindings in the corresponding Lua files. Happy coding!
