-- Mark changed lines beside the line numbers, and act on one hunk (block of changed lines) at a time
vim.pack.add({ 'https://github.com/lewis6991/gitsigns.nvim' })

local gitsigns = require('gitsigns')

-- Next or previous hunk. When comparing two files, keep Neovim's own ]c and [c.
local function go_to_hunk(keys, direction)
  if vim.wo.diff then
    vim.cmd.normal({ vim.v.count1 .. keys, bang = true })
  else
    gitsigns.nav_hunk(direction)
  end
end

-- Skip files that git doesn't track yet: they have no history, and gitsigns fails on them
local function blame_file()
  local file = vim.api.nvim_buf_get_name(0)
  local git = { 'git', '-C', vim.fs.dirname(file), 'ls-files', '--error-unmatch', '--', file }
  if vim.fn.filereadable(file) == 1 and vim.system(git):wait().code ~= 0 then
    vim.notify('Nothing to blame: git does not track this file yet')
  else
    gitsigns.blame()
  end
end

local function selected_lines() return { vim.fn.line('.'), vim.fn.line('v') } end

gitsigns.setup({
  attach_to_untracked = true, -- also mark new files that git doesn't track yet
  sign_priority = 20, -- above errors and warnings (10 to 13), so they can't hide the git mark
  on_attach = function(buf)
    local function map(mode, keys, action, desc) vim.keymap.set(mode, keys, action, { buffer = buf, desc = desc }) end

    map('n', ']c', function() go_to_hunk(']c', 'next') end, 'Next Hunk')
    map('n', '[c', function() go_to_hunk('[c', 'prev') end, 'Previous Hunk')

    map('n', '<leader>hp', gitsigns.preview_hunk, '[H]unk [P]review')
    map('n', '<leader>hs', gitsigns.stage_hunk, '[H]unk [S]tage (Again to Unstage)')
    map('x', '<leader>hs', function() gitsigns.stage_hunk(selected_lines()) end, '[H]unk [S]tage Selected Lines')
    map('n', '<leader>hS', gitsigns.stage_buffer, '[H]unk [S]tage Whole File')
    map('n', '<leader>hr', gitsigns.reset_hunk, '[H]unk [R]eset (Discard the Change)')
    map('x', '<leader>hr', function() gitsigns.reset_hunk(selected_lines()) end, '[H]unk [R]eset Selected Lines')
    map('n', '<leader>hR', gitsigns.reset_buffer, '[H]unk [R]eset Whole File')
    map('n', '<leader>hb', function() gitsigns.blame_line({ full = true }) end, '[H]unk [B]lame Line')
    map('n', '<leader>hB', blame_file, '[H]unk [B]lame Whole File')
    map('n', '<leader>hd', gitsigns.diffthis, '[H]unk [D]iff (Old and New Side by Side)')
  end,
})
