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
    'html-lsp',
    'json-lsp',
    'yaml-language-server',
    'bash-language-server',
    'shellcheck', -- finds mistakes in shell scripts, run by bash-language-server
    'postgres-language-server',
    'dockerfile-language-server', -- also formats
    'tombi', -- TOML, also formats
    {
      'powershell-editor-services', -- also formats
      condition = function() return vim.fn.executable('pwsh') == 1 or vim.fn.executable('powershell') == 1 end,
    },

    -- Formatters, used in plugin/formatting.lua
    'oxfmt',
    'prettierd',
    'prettier',
    'stylua',
    'shfmt',
    'sql-formatter',
  },
  auto_update = false,
  run_on_start = true,
})
