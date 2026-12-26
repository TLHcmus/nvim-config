vim.pack.add({ 'https://github.com/rebelot/kanagawa.nvim' })

require('kanagawa').setup({
  transparent = true, -- show the terminal's own background
  commentStyle = { italic = false },
  keywordStyle = { italic = false },
  colors = {
    theme = {
      all = {
        ui = { bg_gutter = 'none' }, -- same for line numbers and signs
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
