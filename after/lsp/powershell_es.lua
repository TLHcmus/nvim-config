-- Where Mason installs the server, and which PowerShell runs it: 7 (pwsh) if installed, otherwise the one in Windows
return {
  bundle_path = vim.fs.joinpath(vim.fn.stdpath('data'), 'mason/packages/powershell-editor-services'),
  shell = vim.fn.executable('pwsh') == 1 and 'pwsh' or 'powershell',
}
