-- Language servers. Settings for a single server go in after/lsp/<name>.lua.
vim.pack.add({
  'https://github.com/mason-org/mason.nvim', -- installs the servers
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim', -- needs mason; keeps the list below installed
  'https://github.com/neovim/nvim-lspconfig', -- default settings for each server
})

require('mason').setup()

-- Mason's names, see :Mason. Update them with :MasonToolsUpdate.
require('mason-tool-installer').setup({
  ensure_installed = {
    'lua-language-server',
    'vtsls', -- JavaScript and TypeScript
    'eslint-lsp',
    'oxlint',
    'css-lsp',
    'tailwindcss-language-server',
    'roslyn-language-server', -- C#, needs .NET
  },
  auto_update = false,
  run_on_start = true,
})

-- Let servers update imports when a file is renamed in the explorer
vim.lsp.config('*', {
  capabilities = {
    workspace = { fileOperations = { didRename = true, willRename = true } },
  },
})

-- Neovim's names for the same servers. Each one starts when a matching file is opened.
vim.lsp.enable({
  'lua_ls',
  'vtsls',
  'eslint', -- only in projects with an ESLint config
  'oxlint', -- only in projects with an oxlint config
  'cssls',
  'tailwindcss', -- only in projects that use Tailwind
  'roslyn_ls',
})

-- When a line has several problems, show the most serious one first
vim.diagnostic.config({ severity_sort = true })
