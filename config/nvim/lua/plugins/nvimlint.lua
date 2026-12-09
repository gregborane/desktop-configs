vim.pack.add({
  "https://github.com/mfussenegger/nvim-lint",
})

local lint = require("lint")
lint.linters_by_ft = { fish = { "fish" } }
vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  group = vim.api.nvim_create_augroup("nvim-lint", { clear = true }),
  callback = function(args)
    lint.try_lint(nil, { bufnr = args.buf })
  end,
})
