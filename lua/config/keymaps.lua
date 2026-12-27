-- General keymaps only. Plugin keymaps live with their plugin in plugin/.
local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear search highlight' })

-- Move between windows
map('n', '<C-h>', '<C-w>h', { desc = 'Go to left window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to lower window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to upper window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to right window' })

-- Resize the current window
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Make window taller' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Make window shorter' })
map('n', '<C-Right>', '<cmd>vertical resize +4<cr>', { desc = 'Make window wider' })
map('n', '<C-Left>', '<cmd>vertical resize -4<cr>', { desc = 'Make window narrower' })

-- Tabs: switch with the built-in gt, gT and {number}gt
map('n', 'te', '<cmd>tabedit<cr>', { desc = 'Open a new tab' })

-- Keep the selection when indenting
map('x', '<', '<gv', { desc = 'Indent left' })
map('x', '>', '>gv', { desc = 'Indent right' })

-- Move the selected lines and re-indent them
map('x', 'J', ":m '>+1<cr>gv=gv", { desc = 'Move selection down', silent = true })
map('x', 'K', ":m '<-2<cr>gv=gv", { desc = 'Move selection up', silent = true })

-- Keep the cursor centered when jumping (zz centers, zv opens folds)
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll half a page down' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll half a page up' })
map('n', 'n', 'nzzzv', { desc = 'Next search match' })
map('n', 'N', 'Nzzzv', { desc = 'Previous search match' })

-- Paste over a selection without losing what was copied
map('x', 'p', 'P', { desc = 'Paste and keep the copied text' })

-- Delete without copying, e.g. <leader>dd, <leader>dw, or on a selection
map({ 'n', 'x' }, '<leader>d', '"_d', { desc = 'Delete without copying' })

-- Not mapped in insert mode, where Neovim uses it for LSP signature help
map({ 'n', 'x' }, '<C-s>', '<cmd>write<cr>', { desc = 'Save file' })

map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Replaces the built-in "add 1 to the number under the cursor"
map({ 'n', 'x' }, '<C-a>', '<Esc>ggVG', { desc = 'Select all' })
