-- Installs language servers and formatters. See them with :Mason, update with :MasonToolsUpdate.
vim.pack.add({
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim', -- needs mason; keeps the list below installed
})

require('mason').setup()

require('mason-tool-installer').setup({
  ensure_installed = {
    -- Language servers, turned on in plugin/lsp.lua
    'lua-language-server',
    'vtsls', -- JavaScript and TypeScript
    'eslint-lsp',
    'oxlint',
    'css-lsp',
    'tailwindcss-language-server',
    'roslyn-language-server', -- C#, needs .NET

    -- Formatters, used in plugin/formatting.lua
    'oxfmt',
    'prettierd',
    'prettier',
    'stylua',
    'shfmt',
  },
  auto_update = false,
  run_on_start = true,
})
