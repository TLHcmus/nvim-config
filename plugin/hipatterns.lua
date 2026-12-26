vim.pack.add({ 'https://github.com/nvim-mini/mini.hipatterns' })

-- Highlight these as whole, uppercase words
require('mini.hipatterns').setup({
  highlighters = {
    todo = { pattern = '%f[%w_]()TODO()%f[^%w_]', group = 'MiniHipatternsTodo' },
    fixme = { pattern = '%f[%w_]()FIXME()%f[^%w_]', group = 'MiniHipatternsFixme' },
    hack = { pattern = '%f[%w_]()HACK()%f[^%w_]', group = 'MiniHipatternsHack' },
    note = { pattern = '%f[%w_]()NOTE()%f[^%w_]', group = 'MiniHipatternsNote' },
  },
})
