-- Syntax-aware highlighting. Folding is set up in lua/config/options.lua.
-- Needs tree-sitter-cli 0.26.1+ and a C compiler to build the parsers.

-- On Windows, tree-sitter looks for Microsoft's compiler (cl) by default. Use gcc if cl isn't available.
-- Set before the plugin is added, because installing or updating it also builds parsers.
if vim.fn.has('win32') == 1 and not vim.env.CC and vim.fn.executable('cl') == 0 and vim.fn.executable('gcc') == 1 then
  vim.env.CC = 'gcc'
end

vim.pack.add({ 'https://github.com/nvim-treesitter/nvim-treesitter' })

-- Installs the missing ones in the background
-- stylua: ignore
require('nvim-treesitter').install({
  'astro', 'bash', 'c', 'c_sharp', 'cmake', 'cpp', 'css', 'diff', 'dockerfile', 'fish', 'gitignore',
  'go', 'graphql', 'html', 'http', 'java', 'javascript', 'jsdoc', 'json', 'lua', 'luadoc',
  'luap', 'markdown', 'markdown_inline', 'php', 'powershell', 'printf', 'python', 'query', 'regex', 'rust', 'scss',
  'sql', 'svelte', 'toml', 'tsx', 'typescript', 'vim', 'vimdoc', 'xml', 'yaml', 'zsh',
})

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('config.treesitter', { clear = true }),
  desc = 'Start Treesitter highlighting when there is a parser',
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.language.add(lang) then
      vim.treesitter.start(ev.buf, lang)
    end
  end,
})
