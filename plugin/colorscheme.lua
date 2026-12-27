vim.pack.add({ 'https://github.com/rebelot/kanagawa.nvim' })

require('kanagawa').setup({
  transparent = true, -- show the terminal's own background
  commentStyle = { italic = false },
  keywordStyle = { italic = false },
  colors = {
    theme = {
      all = {
        ui = {
          bg_gutter = 'none', -- same for line numbers and signs
          float = { -- floating windows: a bit darker than the terminal's #282c34
            bg = '#21252b',
            bg_border = '#21252b',
            fg_border = '#938aa9', -- same color as the window titles
          },
        },
      },
    },
  },
  overrides = function()
    return {
      ['@variable.builtin'] = { italic = false }, -- self, this, etc.
    }
  end,
})

vim.cmd.colorscheme('kanagawa-wave')
