-- SQL
--
-- Format with sqlfluff on save, only in projects that have a .sqlfluff (the
-- project's config decides dialect and style). No linting, completion or
-- database UI.

return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "sqlfluff" } },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { sql = { "sqlfluff" } },
      formatters = {
        sqlfluff = { args = { "format", "-" } },
      },
    },
  },
}
