vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
})

local ts = require("nvim-treesitter")
ts.setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
ts.install({
  "bash",
  "c",
  "css",
  "diff",
  "html",
  "javascript",
  "jsdoc",
  "json",
  "latex",
  "lua",
  "luadoc",
  "luap",
  "markdown",
  "markdown_inline",
  "printf",
  "python",
  "query",
  "norg",
  "regex",
  "scss",
  "svelte",
  "toml",
  "tsx",
  "typescript",
  "typst",
  "vim",
  "vimdoc",
  "vue",
  "xml",
  "yaml",
})

require("nvim-treesitter-textobjects").setup({ move = { set_jumps = true } })
local move = require("nvim-treesitter-textobjects.move")
local mappings = {
  ["]f"] = { "goto_next_start", "@function.outer" },
  ["[f"] = { "goto_previous_start", "@function.outer" },
  ["]F"] = { "goto_next_end", "@function.outer" },
  ["[F"] = { "goto_previous_end", "@function.outer" },
  ["]c"] = { "goto_next_start", "@class.outer" },
  ["[c"] = { "goto_previous_start", "@class.outer" },
  ["]C"] = { "goto_next_end", "@class.outer" },
  ["[C"] = { "goto_previous_end", "@class.outer" },
  ["]a"] = { "goto_next_start", "@parameter.inner" },
  ["[a"] = { "goto_previous_start", "@parameter.inner" },
  ["]A"] = { "goto_next_end", "@parameter.inner" },
  ["[A"] = { "goto_previous_end", "@parameter.inner" },
}

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(args)
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    vim.wo[0].foldmethod = "expr"
    vim.wo[0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.wo[0].foldtext = ""
    vim.wo[0].foldlevel = 99
    for key, spec in pairs(mappings) do
      vim.keymap.set({ "n", "x", "o" }, key, function()
        if vim.wo.diff and key:match("[cC]") then
          return vim.cmd("normal! " .. key)
        end
        move[spec[1]](spec[2], "textobjects")
      end, { buffer = args.buf, silent = true })
    end
  end,
})
