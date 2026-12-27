-- Suggestions while typing. Also tells the language servers what the menu supports.
vim.pack.add({
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1') }, -- stay on 1.x
})

require('blink.cmp').setup({
  keymap = { preset = 'enter' }, -- Enter accepts, Ctrl-n / Ctrl-p or arrows select
  completion = {
    list = { selection = { preselect = false } }, -- so Enter still makes a new line until something is selected
    accept = { auto_brackets = { enabled = true } },
    documentation = { auto_show = true, auto_show_delay_ms = 200 },
    ghost_text = { enabled = false },
    menu = {
      draw = {
        treesitter = { 'lsp' }, -- color suggestions like code
        components = {
          kind_icon = { -- shared icons if available, otherwise blink's own
            text = function(ctx)
              return (MiniIcons and MiniIcons.get('lsp', ctx.kind) or ctx.kind_icon) .. ctx.icon_gap
            end,
            highlight = function(ctx)
              return MiniIcons and select(2, MiniIcons.get('lsp', ctx.kind)) or ctx.kind_hl
            end,
          },
        },
      },
    },
  },
  cmdline = {
    completion = {
      menu = {
        auto_show = function() return vim.fn.getcmdtype() == ':' end, -- not for / searches
      },
      list = { selection = { preselect = false } },
      ghost_text = { enabled = false },
    },
  },
})
