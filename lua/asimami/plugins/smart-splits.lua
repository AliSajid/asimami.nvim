-- CTRL+<hjkl> moves between Neovim windows and, at Neovim's edge, on into the
-- neighbouring WezTerm pane (smart-splits drives `wezterm cli`). WezTerm leaves
-- these keys unbound so the shell keeps them; WezTerm panes use Leader+<hjkl>.
return {
  specs = {
    { src = 'https://github.com/mrjones2014/smart-splits.nvim' },
  },
  config = function()
    local smart_splits = require 'smart-splits'
    -- Stop at the outer edge instead of wrapping around, like <C-w><C-h>.
    smart_splits.setup { at_edge = 'stop' }

    local map = vim.keymap.set
    map('n', '<C-h>', smart_splits.move_cursor_left, { desc = 'Move focus left (window or WezTerm pane)' })
    map('n', '<C-j>', smart_splits.move_cursor_down, { desc = 'Move focus down (window or WezTerm pane)' })
    map('n', '<C-k>', smart_splits.move_cursor_up, { desc = 'Move focus up (window or WezTerm pane)' })
    map('n', '<C-l>', smart_splits.move_cursor_right, { desc = 'Move focus right (window or WezTerm pane)' })
  end,
}
