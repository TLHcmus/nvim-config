-- Build commands to run after a plugin is installed or updated.
-- Keys are plugin names, values are one of:
--   { 'make' }     a terminal command, run in the plugin's directory
--   ':SomeCommand' a Neovim command
---@type table<string, string[]|string>
local builds = {
  ['nvim-treesitter'] = ':TSUpdate', -- keep the parsers in sync with the plugin
}

vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('config.pack', { clear = true }),
  desc = 'Run plugin build commands',
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    local cmd = builds[name]
    if not cmd or kind == 'delete' then
      return
    end

    if type(cmd) == 'string' then
      vim.cmd.packadd(name) -- the command only exists once the plugin is loaded
      vim.cmd(cmd)
      return
    end

    local result = vim.system(cmd, { cwd = ev.data.path, text = true }):wait()
    if result.code ~= 0 then
      vim.notify(('Build failed for %s:\n%s'):format(name, result.stderr), vim.log.levels.ERROR)
    end
  end,
})
