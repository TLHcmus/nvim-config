-- A collection of tools; only the ones enabled in setup() are used.
-- Keep them all in this file, because setup() can only be called once.
vim.pack.add({ 'https://github.com/folke/snacks.nvim' })

require('snacks').setup({
  explorer = { enabled = true }, -- file explorer, also opens for `nvim .`
  picker = { -- fuzzy finder, uses ripgrep and fd
    enabled = true,
    sources = {
      files = { hidden = true }, -- include files starting with a dot
      explorer = { -- the explorer is a picker: float it instead of using a sidebar
        hidden = true, -- show files starting with a dot (H toggles)
        layout = {
          preset = 'default',
          preview = true,
          auto_hide = { 'input' }, -- hide the search box until / is pressed
        },
        auto_close = true, -- close when moving to another window
        jump = { close = true }, -- close after opening a file
        actions = {
          -- Open what was clicked, but not on empty space or when dragging the border
          click = function(picker)
            local win, mouse = picker.list.win.win, vim.fn.getmousepos()
            local on_item = mouse.winid == win and mouse.column > 0 and mouse.line <= picker.list:count()
            if on_item and mouse.line == vim.api.nvim_win_get_cursor(win)[1] then
              picker:action('confirm')
            end
          end,
        },
        win = {
          list = {
            keys = {
              ['<LeftRelease>'] = 'click', -- open with a single click
              ['<2-LeftMouse>'] = function() end, -- a double-click already opened it
              ['<2-LeftRelease>'] = function() end,
            },
          },
        },
      },
    },
    win = { -- toggle hidden files with Alt-. because herdr uses Alt-h to switch tabs
      input = { keys = { ['<a-h>'] = false, ['<a-.>'] = { 'toggle_hidden', mode = { 'i', 'n' } } } },
      list = { keys = { ['<a-h>'] = false, ['<a-.>'] = 'toggle_hidden' } },
    },
  },
})

-- Picker
local function map(keys, picker, desc)
  vim.keymap.set('n', keys, function() Snacks.picker[picker]() end, { desc = desc })
end

map('<leader>sf', 'files', '[S]earch [F]iles')
map('<leader>sg', 'grep', '[S]earch by [G]rep (Text in All Files)')
map('<leader>sh', 'help', '[S]earch [H]elp Pages')
map('<leader>sk', 'keymaps', '[S]earch [K]eymaps')
map('<leader>sr', 'resume', '[S]earch [R]esume (Reopen the Last One)')
map('<leader><leader>', 'buffers', '[ ] Search Open Buffers')

-- Code navigation, only in files with a language server. One result opens directly, several open the picker.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('config.lsp_keymaps', { clear = true }),
  desc = 'Add code navigation keymaps',
  callback = function(ev)
    local function goto_map(keys, picker, desc)
      -- nowait: run gr right away instead of waiting for Neovim's own grn, gra, etc.
      vim.keymap.set('n', keys, function() Snacks.picker[picker]() end, { buffer = ev.buf, nowait = true, desc = desc })
    end

    goto_map('gd', 'lsp_definitions', '[G]oto [D]efinition')
    goto_map('gD', 'lsp_declarations', '[G]oto [D]eclaration')
    goto_map('gr', 'lsp_references', '[G]oto [R]eferences')
    goto_map('gi', 'lsp_implementations', '[G]oto [I]mplementation')
  end,
})

-- Explorer
vim.keymap.set('n', '<leader>e', function() Snacks.explorer() end, { desc = 'File [E]xplorer (Floating)' })
vim.keymap.set('n', '<leader>E', function()
  Snacks.explorer({
    layout = { preset = 'sidebar', preview = false },
    auto_close = false, -- stay open while editing
    jump = { close = false },
  })
end, { desc = 'File [E]xplorer (Sidebar)' })
