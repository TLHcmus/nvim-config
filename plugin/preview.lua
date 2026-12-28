-- Preview Markdown in a split on the right, or Markdown, HTML, SVG and AsciiDoc in the browser
vim.pack.add({
  'https://github.com/MeanderingProgrammer/render-markdown.nvim', -- split
  'https://github.com/brianhuster/live-preview.nvim', -- browser
})

require('render-markdown').setup({
  render_modes = false, -- never render the file being edited
  sign = { enabled = false }, -- no icons in the sign column
  overrides = {
    buftype = { nofile = { enabled = false } }, -- leave documentation popups as they are
    preview = { enabled = true, render_modes = true },
  },
})

-- Fix two problems with the split preview: using it inside the preview opened a second one instead of
-- closing it, and it failed if the preview had been closed without the plugin noticing.
-- There is no public way to do this, so it uses the plugin's internals.
local split_preview = require('render-markdown.core.preview')
local toggle_split_preview = split_preview.open
function split_preview.open(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  buf = split_preview.get(buf) or buf -- inside the preview, use the file it shows
  local shown = split_preview.buffers[buf]
  if shown and not vim.api.nvim_buf_is_valid(shown) then
    split_preview.buffers[buf] = nil
    vim.api.nvim_clear_autocmds({ group = split_preview.group, buffer = buf })
  end
  toggle_split_preview(buf)
end

-- Runs a small web server that only this computer can reach, until toggled off or Neovim closes
local function toggle_browser_preview()
  local preview = require('livepreview')
  if preview.is_running() then
    preview.close()
    return
  end
  local file = vim.api.nvim_buf_get_name(0)
  if not require('livepreview.utils').supported_filetype(file) then
    vim.notify('No browser preview for this type of file')
    return
  end
  -- Serve the project folder, so all its images work. For files outside it, serve the file's own folder.
  local in_project = vim.fs.relpath(vim.fn.getcwd(), file) ~= nil
  require('livepreview.config').set({ dynamic_root = not in_project })
  vim.cmd('LivePreview start')
end

vim.keymap.set('n', '<leader>tm', '<cmd>RenderMarkdown preview<cr>', { desc = '[T]oggle [M]arkdown Preview (Split)' })
vim.keymap.set('n', '<leader>tM', toggle_browser_preview, { desc = '[T]oggle [M]arkup Preview (Browser)' })
