-- Autocmds and user commands, loaded on the VeryLazy event.
-- LazyVim's defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

-- :CodeStyle [auto|google|ros2]
require("util.codestyle").setup()

-- Show the diagnostic under the cursor in a popup once the cursor rests there
-- (after 'updatetime', 200ms in LazyVim). Closes when the cursor moves.
-- Inline diagnostic text is off, see plugins/diagnostics.lua.
vim.api.nvim_create_autocmd("CursorHold", {
  group = vim.api.nvim_create_augroup("diagnostic_hover", { clear = true }),
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
  end,
})
