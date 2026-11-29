return {
  "mfussenegger/nvim-lint",
  optional = true,
  opts = {
    linters_by_ft = {
      dockerfile = { "hadolint" },
    },
    linters = {
      -- Base markdownlint-cli2 config disables MD013 (line-length); all other rules still apply.
      ["markdownlint-cli2"] = {
        prepend_args = { "--config", vim.fn.stdpath("config") .. "/.markdownlint-cli2.yaml" },
      },
    },
  },
}
