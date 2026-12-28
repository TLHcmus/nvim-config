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
