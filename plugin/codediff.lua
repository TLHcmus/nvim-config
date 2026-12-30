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

-- The tree, and the entries on the selected lines. An open folder is left out: its files have their own lines.
local function selected_entries()
  local first, last = vim.fn.line('v'), vim.fn.line('.')
  vim.cmd.normal({ vim.keycode('<Esc>'), bang = true })

  -- codediff has no public way to tell which file is on a line, so this uses its internals
  local explorer = require('codediff.ui.lifecycle').get_panel_view(vim.api.nvim_get_current_tabpage())
  local entries = {}
  for line = math.min(first, last), math.max(first, last) do
    local node = explorer.tree:get_node(line)
    if node and node.data and not (node.data.type == 'directory' and node:is_expanded()) then
      table.insert(entries, node.data)
    end
  end
  return explorer, entries
end

local function run_git(explorer, args, paths)
  local git = vim.list_extend({ 'git', '--literal-pathspecs' }, args)
  local result = vim.system(vim.list_extend(git, paths), { cwd = explorer.data.git_root }):wait()
  if result.code ~= 0 then
    vim.notify(result.stderr, vim.log.levels.ERROR)
  end
end

-- Stage the selected files, or unstage them if they are all staged
local function toggle_selected()
  local explorer, entries = selected_entries()
  local paths = { unstaged = {}, staged = {} }
  for _, entry in ipairs(entries) do
    local group = paths[entry.group]
    if group then
      table.insert(group, entry.dir_path or entry.path)
      if entry.group == 'staged' then
        table.insert(group, entry.old_path) -- the other half of a renamed file
      end
    end
  end

  local staging = #paths.unstaged > 0
  local selected = staging and paths.unstaged or paths.staged
  if #selected == 0 then
    return
  end
  run_git(explorer, { staging and 'add' or 'reset', '--' }, selected)
  require('codediff').refresh()
end

-- Throw away the unstaged changes of the selected files, and delete the ones git doesn't track yet
local function discard_selected()
  local explorer, entries = selected_entries()
  if explorer.data.base_revision or explorer.data.target_revision then
    vim.notify('Can only discard a selection when reviewing uncommitted changes', vim.log.levels.WARN)
    return
  end

  local changed, new = {}, {}
  for _, entry in ipairs(entries) do
    if entry.group == 'unstaged' then
      for _, file in ipairs(entry.files or { entry }) do
        table.insert(file.status == '??' and new or changed, file.path)
      end
    end
  end
  if #changed + #new == 0 then
    vim.notify('No unstaged changes selected', vim.log.levels.WARN)
    return
  end

  local prompt = ('Discard changes to %d file(s) and delete %d new file(s)?'):format(#changed, #new)
  if vim.fn.confirm(prompt, '&Discard\n&Cancel', 2, 'Warning') ~= 1 then
    return
  end
  if #changed > 0 then
    run_git(explorer, { 'restore', '--' }, changed)
  end
  if #new > 0 then
    run_git(explorer, { 'clean', '-f', '--' }, new)
  end

  -- Show the restored text in files that are open, but leave files with unsaved edits alone
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == '' and not vim.bo[buf].modified then
      vim.cmd('silent! checktime ' .. buf)
    end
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
    vim.keymap.set('x', 'X', discard_selected, { buffer = ev.buf, nowait = true, desc = 'Discard Selected Files' })
  end,
})

vim.keymap.set('n', '<leader>gs', '<cmd>CodeDiff<cr>', { desc = '[G]it [S]tatus (Review Changes)' })
vim.keymap.set('n', '<leader>gl', '<cmd>CodeDiff history<cr>', { desc = '[G]it [L]og (Review Commits)' })
