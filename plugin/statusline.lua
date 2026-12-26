vim.pack.add({
  'https://github.com/nvim-mini/mini.icons',
  'https://github.com/nvim-lualine/lualine.nvim',
})

require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons() -- lualine looks for nvim-web-devicons

-- Follow the colorscheme, but give the middle section the cursor line's background
-- so the bar stands out. Runs again whenever the colorscheme changes.
local function theme()
  local colors = require('lualine.utils.loader').load_theme('auto')
  local cursorline = vim.api.nvim_get_hl(0, { name = 'CursorLine', link = false })
  if cursorline.bg then
    colors.normal.c.bg = ('#%06x'):format(cursorline.bg)
  end
  return colors
end

-- Layout based on LazyVim's statusline
require('lualine').setup({
  options = { theme = theme },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch' },
    lualine_c = {
      {
        'diagnostics',
        symbols = { error = ' ', warn = ' ', info = ' ', hint = ' ' },
      },
      { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
      { 'filename', path = 1, symbols = { modified = '●', readonly = '󰌾' } }, -- path = 1: relative path
    },
    lualine_x = {
      { 'diff', symbols = { added = ' ', modified = ' ', removed = ' ' } },
      'encoding',
    },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})
