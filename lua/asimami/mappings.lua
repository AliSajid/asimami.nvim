local map = vim.keymap.set
local utils = require 'asimami.utils'

-- No need to use shift key for command mode
map({ 'n', 'v' }, ';', ':', { nowait = true })

-- Easy indenting in visual mode
map('v', '>', '>gv', { desc = 'indent' })

-- Mapping for the cheatsheet
map('n', '<Leader>ch', '<cmd>Cheatsheet<CR>')

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
map('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
map('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
map('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
map('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Split navigation (CTRL+<hjkl>) is set up by smart-splits.nvim in
-- lua/asimami/plugins/smart-splits.lua, so it continues into WezTerm panes.

-- Shortcut to add current timestamp
map('n', '<LEADER>iT', utils.insertTimestamp, { desc = '[I]nsert [T]imestamp' })
map('n', '<LEADER>it', utils.insertTime, { desc = '[I]nsert [T]ime' })
map('n', '<LEADER>id', utils.insertDate, { desc = '[I]nsert [D]ate' })

-- Shortcut to launch the Vivify preview
map('n', '<LEADER>vv', '<PLUG>:Vivify')

-- Shortcutes to help with R package development
map('n', '<LocalLeader>rdt', 'require("r.send").cmd("library(devtools)")', { desc = 'Load R [d]ev[t]ools in console' })
