-- Don't let Mason install hadolint (its Darwin build is x86_64 and segfaults);
-- use the Homebrew-installed hadolint on PATH instead.
return {
  "mason-org/mason.nvim",
  opts = function(_, opts)
    opts.ensure_installed = vim.tbl_filter(function(tool)
      return tool ~= "hadolint"
    end, opts.ensure_installed or {})
  end,
}
