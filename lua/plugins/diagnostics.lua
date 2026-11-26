-- Diagnostics (errors/warnings from LSP servers)
--
-- No inline text at the end of lines: problems are marked with a coloured
-- squiggle and a gutter icon only. Rest the cursor on a squiggle and the full
-- message pops up in a wrapped, bordered box (autocmd in config/autocmds.lua).
-- F8 / Shift+F8 still jump between problems.

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false,
        float = {
          border = "rounded",
          source = "if_many", -- prefix with rustc/clippy/etc. when several sources report
          max_width = 80, -- wrap long messages instead of running off the screen
        },
      },
    },
  },
}
