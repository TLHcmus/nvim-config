-- General keymaps only. Plugin keymaps live with their plugin in plugin/.
local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear Search Highlight' })

-- Move between windows
map('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window' })

-- Resize the current window
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Make Window Taller' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Make Window Shorter' })
map('n', '<C-Right>', '<cmd>vertical resize +4<cr>', { desc = 'Make Window Wider' })
map('n', '<C-Left>', '<cmd>vertical resize -4<cr>', { desc = 'Make Window Narrower' })

-- Tabs: switch with the built-in gt, gT and {number}gt
map('n', 'te', '<cmd>tabedit<cr>', { desc = '[T]ab [E]dit (Open a New Tab)' })

-- Keep the selection when indenting
map('x', '<', '<gv', { desc = 'Indent Left' })
map('x', '>', '>gv', { desc = 'Indent Right' })

-- Move the selected lines and re-indent them
map('x', 'J', ":m '>+1<cr>gv=gv", { desc = 'Move Selection Down', silent = true })
map('x', 'K', ":m '<-2<cr>gv=gv", { desc = 'Move Selection Up', silent = true })

-- Keep the cursor centered when jumping (zz centers, zv opens folds)
map('n', '<C-d>', '<C-d>zz', { desc = 'Scroll Half a Page [D]own' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Scroll Half a Page [U]p' })
map('n', 'n', 'nzzzv', { desc = '[N]ext Search Match' })
map('n', 'N', 'Nzzzv', { desc = 'Previous Search Match' })

-- Paste over a selection without losing what was copied
map('x', 'p', 'P', { desc = '[P]aste and Keep the Copied Text' })

-- Delete without copying, e.g. <leader>dd, <leader>dw, or on a selection
map({ 'n', 'x' }, '<leader>d', '"_d', { desc = '[D]elete Without Copying' })

-- Change text or delete one character without copying it. Plain d, and x on a selection, still cut.
map({ 'n', 'x' }, 'c', '"_c', { desc = '[C]hange Without Copying' })
map({ 'n', 'x' }, 'C', '"_C', { desc = '[C]hange to End of Line Without Copying' })
map('n', 'x', '"_x', { desc = 'Delete Character Without Copying' })

-- Not mapped in insert mode, where Neovim uses it for LSP signature help
map({ 'n', 'x' }, '<C-s>', '<cmd>write<cr>', { desc = '[S]ave File' })

map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit Terminal Mode' })

-- Replaces the built-in "add 1 to the number under the cursor"
map({ 'n', 'x' }, '<C-a>', '<Esc>ggVG', { desc = 'Select [A]ll' })
