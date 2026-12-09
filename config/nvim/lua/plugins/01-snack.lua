-- Snacks provides small UI utilities. Telescope remains the primary picker.
vim.pack.add({
	"https://github.com/folke/snacks.nvim",
})

---@type snacks.Config
require("snacks").setup({
	-- Useful regardless of language or project.
	bigfile = { enabled = true },
	input = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	scroll = { enabled = true },

	-- Lightweight file browser. Telescope is still used for search and grep.
	explorer = { enabled = true },

	-- Show the current scope and improve the status column.
	scope = { enabled = true },
	statuscolumn = { enabled = true },

	-- Keep the dashboard, but route searches through Telescope.
	dashboard = {
		enabled = true,
		preset = {
			header = [[
██   ██╗██╗██╗
╚██ ██╔╝██║██║
 ╚███═╝ ██║██║
 ██╔██╗ ██║██║
██╔╝ ██╗██║██║
╚═╝  ╚═╝╚═╝╚═╝]],

			---@type snacks.dashboard.Item[]
			keys = {
				{
					icon = " ",
					key = "f",
					desc = "Find File",
					action = ":Telescope find_files",
				},
				{
					icon = " ",
					key = "n",
					desc = "New File",
					action = ":ene | startinsert",
				},
				{
					icon = " ",
					key = "g",
					desc = "Find Text",
					action = ":Telescope live_grep",
				},
				{
					icon = " ",
					key = "r",
					desc = "Recent Files",
					action = ":Telescope oldfiles",
				},
				{
					icon = " ",
					key = "c",
					desc = "Config",
					action = function()
						require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
					end,
				},
				{
					icon = " ",
					key = "h",
					desc = "Health",
					action = ":checkhealth",
				},
				{
					icon = " ",
					key = "q",
					desc = "Quit",
					action = ":qa",
				},
			},
		},
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
		},
	},
})

local map = vim.keymap.set

map("n", "<leader>fe", function()
	Snacks.explorer.open()
end, { desc = "File Explorer" })
