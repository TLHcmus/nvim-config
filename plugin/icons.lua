-- One icon source for every plugin
vim.pack.add({ 'https://github.com/nvim-mini/mini.icons' })

require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons() -- for plugins that expect nvim-web-devicons
