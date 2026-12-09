-- Select python bin for vim
local conda_prefix = vim.env.CONDA_PREFIX
local conda_python = conda_prefix and vim.fs.joinpath(conda_prefix, "bin", "python")
if conda_python and vim.uv.fs_stat(conda_python) then
  vim.g.python3_host_prog = conda_python
end

-- load files
require("config.load")
require("config.options")
require("config.keybinds")

if vim.fn.exists("+packlockfile") == 1 then
  vim.o.packlockfile = vim.fs.joinpath(vim.fn.stdpath("state"), "nvim-pack-lock.json")
end

vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("UserPackBuild", {
    clear = true,
  }),
  callback = function(event)
    local data = event.data

    if data.kind ~= "install" and data.kind ~= "update" then
      return
    end

    if data.spec.name == "telescope-fzf-native.nvim" then
      local result = vim.system({ "make" }, { cwd = data.path, text = true }):wait()
      if result.code ~= 0 then
        error("fzf-native build failed:\n" .. (result.stderr or ""))
      end
    elseif data.spec.name == "blink.cmp" then
      vim.schedule(function()
        require("blink.cmp").build():pwait()
      end)
    end
  end,
})

local plugin_dir = vim.fn.stdpath("config") .. "/lua/plugins"
for _, file in ipairs(vim.fn.readdir(plugin_dir)) do
  if file:match("%.lua$") and file ~= "example.lua" then
    require("plugins." .. file:gsub("%.lua$", ""))
  end
end
