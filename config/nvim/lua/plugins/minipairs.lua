vim.pack.add({
  "https://github.com/windwp/nvim-autopairs",
})

local opts = {
  ignored_next_char = [=[[%w%%%'%[%"%.%`%$]]=],
}

vim.api.nvim_create_autocmd("InsertEnter", {
  once = true,
  callback = function()
    local npairs = require("nvim-autopairs")

    npairs.setup(opts)
    npairs.remove_rule("`")
  end,
})
