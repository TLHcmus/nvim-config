-- Language servers. They are installed by plugin/mason.lua.
-- Settings for a single server go in after/lsp/<name>.lua.
vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig' }) -- default settings for each server

-- Let servers update imports when a file is renamed in the explorer
vim.lsp.config('*', {
  capabilities = {
    workspace = { fileOperations = { didRename = true, willRename = true } },
  },
})

-- Each one starts when a matching file is opened. The names differ from Mason's.
vim.lsp.enable({
  'lua_ls',
  'vtsls', -- JavaScript and TypeScript
  'eslint', -- only in projects with an ESLint config
  'oxlint', -- only in projects with an oxlint config
  'cssls',
  'tailwindcss', -- only in projects that use Tailwind
  'roslyn_ls', -- C#
})

vim.diagnostic.config({
  severity_sort = true, -- when a line has several problems, show the most serious one first
  virtual_text = true, -- show the message at the end of the line
})

-- Press twice to move into the popup, then q to close it
vim.keymap.set('n', '<leader>cd', vim.diagnostic.open_float, { desc = '[C]ode [D]iagnostic (Show Full Message)' })
