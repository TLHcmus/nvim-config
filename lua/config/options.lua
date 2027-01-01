-- Leader keys: must be set before any keymap that uses them
vim.g.mapleader = ' ' -- prefix for global keymaps
vim.g.maplocalleader = ' ' -- prefix for filetype-specific keymaps

-- UI
vim.o.number = true -- show line numbers
vim.o.cursorline = true -- highlight the line the cursor is on
vim.o.signcolumn = 'yes:2' -- always show it, with room for a git mark and an error on the same line
vim.o.scrolloff = 10 -- keep 10 lines visible above and below the cursor
vim.o.sidescrolloff = 10 -- keep 10 columns visible left and right of the cursor
vim.o.wrap = false -- don't wrap long lines
vim.o.list = true -- show invisible characters, as defined in listchars
-- Tabs, trailing spaces, non-breaking spaces. Tabs used as indentation stay blank: indent guides are drawn there
vim.opt.listchars = { tab = '» ', leadtab = '  ', trail = '·', nbsp = '␣' }
vim.o.showmode = false -- the statusline shows the mode instead
vim.o.laststatus = 3 -- one statusline for the whole screen, not one per window
vim.o.title = true -- show the current file in the terminal's window title

-- Windows
vim.o.splitright = true -- open vertical splits to the right
vim.o.splitbelow = true -- open horizontal splits below

-- Indentation (default; override per filetype in after/ftplugin/)
vim.o.expandtab = true -- insert spaces when pressing Tab
vim.o.shiftwidth = 2 -- spaces per indent level
vim.o.tabstop = 2 -- display width of a tab character
vim.o.softtabstop = 2 -- spaces that Tab inserts and Backspace removes

-- Folding (needs a Treesitter parser for the language)
vim.o.foldmethod = 'expr' -- fold based on foldexpr
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()' -- fold by syntax: functions, tables, etc.
vim.o.foldlevel = 99 -- start with everything unfolded
vim.o.foldlevelstart = 99 -- also when reopening a file whose folds were closed

-- Search
vim.o.ignorecase = true -- ignore case when searching
vim.o.smartcase = true -- ...unless the search contains an uppercase letter

-- Finding files and command-line completion
vim.opt.path:append('**') -- let :find search subfolders
vim.o.wildmode = 'longest:full,full' -- first Tab completes the common part, next Tabs cycle through matches
-- stylua: ignore
vim.opt.wildignore:append({ -- skip these when completing file names
  '*/node_modules/*',
  '*.o', '*.obj', -- C and C++
  '*.pyc', -- Python
  '*.class', '*.jar', -- Java
  '*/bin/Debug/*', '*/bin/Release/*', '*/obj/*', '*.dll', '*.pdb', -- C#
})

-- Editing
vim.o.mouse = 'a' -- enable the mouse in all modes
vim.opt.iskeyword:append('-') -- treat foo-bar as one word
vim.o.undofile = true -- keep undo history after closing a file
vim.o.swapfile = false -- no swap files, so no recovery of unsaved changes after a crash
vim.o.confirm = true -- ask to save instead of failing on unsaved changes
vim.o.updatetime = 250 -- ms of inactivity before CursorHold fires

-- Clipboard
vim.o.clipboard = 'unnamedplus' -- use the system clipboard for yank, delete and paste
