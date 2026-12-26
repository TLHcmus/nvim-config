-- Leader keys: must be set before any keymap that uses them
vim.g.mapleader = ' ' -- prefix for global keymaps
vim.g.maplocalleader = ' ' -- prefix for filetype-specific keymaps

-- UI
vim.o.number = true -- show line numbers
vim.o.cursorline = true -- highlight the line the cursor is on
vim.o.signcolumn = 'yes' -- always show the sign column, so text doesn't shift
vim.o.scrolloff = 10 -- keep 10 lines visible above and below the cursor
vim.o.sidescrolloff = 10 -- keep 10 columns visible left and right of the cursor
vim.o.wrap = false -- don't wrap long lines
vim.o.list = true -- show invisible characters, as defined in listchars
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' } -- tabs, trailing spaces, non-breaking spaces
vim.o.showmode = false -- the statusline shows the mode instead
vim.o.laststatus = 3 -- one statusline for the whole screen, not one per window

-- Windows
vim.o.splitright = true -- open vertical splits to the right
vim.o.splitbelow = true -- open horizontal splits below

-- Indentation (default; override per filetype in after/ftplugin/)
vim.o.expandtab = true -- insert spaces when pressing Tab
vim.o.shiftwidth = 2 -- spaces per indent level
vim.o.tabstop = 2 -- display width of a tab character

-- Search
vim.o.ignorecase = true -- ignore case when searching
vim.o.smartcase = true -- ...unless the search contains an uppercase letter

-- Editing
vim.o.mouse = 'a' -- enable the mouse in all modes
vim.opt.iskeyword:append('-') -- treat foo-bar as one word
vim.o.undofile = true -- keep undo history after closing a file
vim.o.confirm = true -- ask to save instead of failing on unsaved changes
vim.o.updatetime = 250 -- ms of inactivity before CursorHold fires and the swap file is written

-- Clipboard
vim.o.clipboard = 'unnamedplus' -- use the system clipboard for yank, delete and paste
