-- 1. Load the plugin
-- (Note: The official GitHub repository is williamboman/mason.nvim)
vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
})

-- 2. Define keymap
vim.keymap.set("n", "<leader>cm", "<cmd>Mason<cr>", { desc = "Mason" })

-- 3. Define options
require("mason").setup()

-- Mason owns standalone formatters; mason-lspconfig owns language servers.
local mr = require("mason-registry")
local tools = { "stylua", "shfmt", "ruff", "tex-fmt", "shellcheck" }
mr.refresh(function()
	for _, tool in ipairs(tools) do
		local p = mr.get_package(tool)
		if not p:is_installed() then
			p:install()
		end
	end
end)
