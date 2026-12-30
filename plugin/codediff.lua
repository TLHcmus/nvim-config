-- Review all changed files: a tree on the left, old and new versions side by side.
-- Downloads its own helper programs from GitHub on first use. Press g? inside for all keys.
vim.pack.add({
  { src = 'https://github.com/esmuellert/codediff.nvim', version = vim.version.range('4') },
})

require('codediff').setup({
  explorer = {
    view_mode = 'tree', -- press i to switch to a flat list
    line_stats = { enabled = true, count_untracked = true }, -- show added and removed lines, also for new files
  },
  keymaps = {
    view = { stage_hunk = false, discard_hunk = false }, -- gitsigns has the same keys, so leave them to it
  },
})

-- Stage the selected files, or unstage them if they are all staged
local function toggle_selected()
  local first, last = vim.fn.line('v'), vim.fn.line('.')
  vim.cmd.normal({ vim.keycode('<Esc>'), bang = true })

  -- codediff has no public way to tell which file is on a line, so this uses its internals
  local explorer = require('codediff.ui.lifecycle').get_panel_view(vim.api.nvim_get_current_tabpage())
  local paths = { unstaged = {}, staged = {} }
  for line = math.min(first, last), math.max(first, last) do
    local node = explorer.tree:get_node(line)
    local data = node and node.data or {}
    local group = paths[data.group]
    if group and data.type == 'directory' then
      if not node:is_expanded() then -- the files of an open folder have their own lines
        table.insert(group, data.dir_path)
      end
    elseif group and data.path then
      table.insert(group, data.path)
      if data.group == 'staged' then
        table.insert(group, data.old_path) -- the other half of a renamed file
      end
    end
  end

  local staging = #paths.unstaged > 0
  local selected = staging and paths.unstaged or paths.staged
  if #selected == 0 then
    return
  end
  local git = { 'git', '--literal-pathspecs', staging and 'add' or 'reset', '--' }
  local result = vim.system(vim.list_extend(git, selected), { cwd = explorer.data.git_root }):wait()
  if result.code ~= 0 then
    vim.notify(result.stderr, vim.log.levels.ERROR)
  end
  require('codediff').refresh()
end

-- A single click works like Enter: open a file, or open and close a folder
local function click()
  local mouse = vim.fn.getmousepos()
  local rows = vim.fn.line('$') - vim.fn.line('w0') + 1
  if mouse.winid == vim.api.nvim_get_current_win() and mouse.line > 0 and mouse.winrow <= rows then
    vim.api.nvim_feedkeys(vim.keycode('<CR>'), 'm', false)
  end
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('config.codediff', { clear = true }),
  pattern = 'codediff-explorer',
  desc = 'Add mouse and selection support to the tree of changed files',
  callback = function(ev)
    vim.keymap.set('n', '<LeftRelease>', click, { buffer = ev.buf, desc = 'Open File or Folder' })
    vim.keymap.set(
      'x',
      '-',
      toggle_selected,
      { buffer = ev.buf, nowait = true, desc = 'Stage or Unstage Selected Files' }
    )
  end,
})

vim.keymap.set('n', '<leader>gs', '<cmd>CodeDiff<cr>', { desc = '[G]it [S]tatus (Review Changes)' })
