-- Show color codes such as #7fb4ca on a background of that color
vim.pack.add({ 'https://github.com/brenoprata10/nvim-highlight-colors' })

require('nvim-highlight-colors').setup({
  enable_ansi = true, -- terminal color codes, in the form \033[0;31m
  enable_tailwind = false,
})

-- Neovim can also color these through LSP; turn that off so it isn't done twice
vim.lsp.document_color.enable(false)
