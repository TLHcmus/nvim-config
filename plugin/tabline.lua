-- Tab bar: each tab is a trapezoid showing its active window's file

-- Use the colorscheme's own colors. Runs again whenever it changes.
local function set_colors()
  local function color(group, key)
    return vim.api.nvim_get_hl(0, { name = group, link = false })[key]
  end
  local active, inactive = color('Identifier', 'fg'), color('CursorLine', 'bg')
  local hl = vim.api.nvim_set_hl

  hl(0, 'TabLineSel', { fg = active, bold = true, reverse = true }) -- text in the background color
  hl(0, 'TabLine', { fg = color('Normal', 'fg'), bg = inactive })
  hl(0, 'TabLineFill', {}) -- transparent
  hl(0, 'TabLineSelEdge', { fg = active })
  hl(0, 'TabLineEdge', { fg = inactive })
end

-- Text for one tab, e.g. "[+] <icon> init.lua"
local function label(tab)
  local buf = vim.api.nvim_win_get_buf(vim.api.nvim_tabpage_get_win(tab))
  if vim.bo[buf].buftype == 'terminal' then
    return '[Terminal]'
  end

  local modified = vim.bo[buf].modified and '[+] ' or ''
  local name = vim.fs.basename(vim.api.nvim_buf_get_name(buf))
  if name == '' then
    return modified .. '[No Name]'
  end

  -- Icons are optional: without an icon plugin, only the name is shown
  local has_icons, icons = pcall(require, 'nvim-web-devicons')
  local icon = has_icons and icons.get_icon(name, nil, { default = true }) or nil

  if vim.fn.strchars(name) > 20 then
    name = vim.fn.strcharpart(name, 0, 17) .. '…'
  end
  return modified .. (icon and icon .. ' ' or '') .. name
end

function _G.Tabline()
  local parts = {}
  for number, tab in ipairs(vim.api.nvim_list_tabpages()) do
    local group = tab == vim.api.nvim_get_current_tabpage() and 'TabLineSel' or 'TabLine'
    local text = label(tab):gsub('%%', '%%%%') -- a plain % has a special meaning here
    parts[#parts + 1] = ('%%%dT%%#%sEdge#%%#%s#   %s   %%#%sEdge#'):format(number, group, group, text, group)
  end
  return table.concat(parts) .. '%#TabLineFill#%T'
end

set_colors()
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('config.tabline', { clear = true }),
  desc = 'Update the tab bar colors',
  callback = set_colors,
})
vim.o.tabline = '%!v:lua.Tabline()'
