-- Format files on save, following the project's own rules
vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })

vim.filetype.add({ extension = { mdx = 'mdx' } }) -- Neovim doesn't know .mdx files by itself

local vite_configs = { 'vite.config.ts', 'vite.config.mts', 'vite.config.js', 'vite.config.mjs' }
local oxfmt_configs = { '.oxfmtrc.json', '.oxfmtrc.jsonc', 'oxfmt.config.ts', 'oxfmt.config.mts' }

-- Vite+ projects keep their oxfmt settings under "fmt" in the Vite config, which only its own `vp` command reads
local function uses_vite_plus(_, ctx)
  local file = vim.fs.find(vite_configs, { path = ctx.dirname, upward = true })[1]
  return file ~= nil and table.concat(vim.fn.readfile(file), '\n'):find('%f[%w_]fmt%s*:') ~= nil
end

local function uses_oxfmt(_, ctx) return vim.fs.root(ctx.dirname, oxfmt_configs) ~= nil end

-- Whether the project has Prettier settings or an .editorconfig, which Prettier also follows
local function uses_prettier(self, ctx)
  return vim.fs.root(ctx.dirname, '.editorconfig') ~= nil
    or require('conform.formatters.prettierd').cwd(self, ctx) ~= nil
end

-- The first one that is installed and fits the project. Without any, the file is left alone.
local web = { 'vite_plus', 'oxfmt', 'prettierd', 'prettier', stop_after_first = true, lsp_format = 'never' }

-- Starting a program for the first time can take over a second on Windows
local timeout_ms = vim.fn.has('win32') == 1 and 3000 or 1000

require('conform').setup({
  formatters_by_ft = {
    javascript = web,
    javascriptreact = web,
    typescript = web,
    typescriptreact = web,
    json = web,
    jsonc = web,
    css = web,
    scss = web,
    less = web,
    html = web,
    markdown = web,
    mdx = web,
    yaml = web,
    lua = { 'stylua' },
    sh = { 'shfmt' },
    bash = { 'shfmt' },
    zsh = { 'shfmt' },
    sql = { 'sql_formatter' },
  },
  formatters = {
    vite_plus = {
      command = require('conform.util').from_node_modules('vp'),
      args = { 'fmt', '--stdin-filepath', '$FILENAME' },
      cwd = require('conform.util').root_file(vite_configs),
      condition = uses_vite_plus,
    },
    oxfmt = { condition = uses_oxfmt },
    prettierd = { condition = uses_prettier },
    prettier = { condition = uses_prettier },
    -- A project can choose another database or style in .sql-formatter.json, searched from the file's folder up
    sql_formatter = {
      args = { '--language', 'postgresql' },
      cwd = function(_, ctx) return ctx.dirname end,
    },
  },
  default_format_opts = { lsp_format = 'fallback' }, -- other languages, e.g. C# and PowerShell, use their language server
  notify_no_formatters = false, -- no message in projects without formatting rules
  format_on_save = function(buf)
    if not vim.b[buf].disable_formatting then
      return { timeout_ms = timeout_ms }
    end
  end,
})

vim.api.nvim_create_user_command('ToggleFormatter', function()
  vim.b.disable_formatting = not vim.b.disable_formatting
  vim.notify('Format on save: ' .. (vim.b.disable_formatting and 'off' or 'on') .. ' for this file')
end, { desc = 'Turn format on save on or off for this file' })
