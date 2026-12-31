-- Check the syntax of any .sql file. To also complete and check tables and columns, a project needs a
-- postgres-language-server.jsonc with its database. `postgres-language-server init` creates one.
---@type vim.lsp.Config
return {
  workspace_required = false, -- by default it only starts in projects with that file
}
