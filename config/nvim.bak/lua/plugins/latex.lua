-- Viewer settings
vim.g.vimtex_view_method = "zathura"
-- vim.g.vimtex_context_pdf_viewer = "okular"

-- Formatting settings
-- vim.g.vimtex_format_enabled = true
-- vim.g.vimtex_format_program = "latexindent"

-- Indentation settings
vim.g.vimtex_indent_enabled = false
vim.g.tex_indent_items = false
vim.g.tex_indent_brace = false

-- Compiler backend
vim.g.vimtex_compiler_method = "latexmk"

-- LaTeX engine selection
vim.g.vimtex_compiler_latexmk_engines = {
  _ = "-lualatex", -- Default engine
  -- _ = "-xelatex", -- Alternative default engine

  pdflatex = "-pdf",
  lualatex = "-lualatex",
  luatex = "-lualatex",
  xelatex = "-xelatex",
}

-- Compiler settings
vim.g.vimtex_compiler_latexmk = {
  out_dir = "build",
  aux_dir = "build",
  options = {
    "-verbose",
    "-interaction=nonstopmode",
    "-file-line-error",
    "-synctex=1",
  },
}

-- Quickfix filters
vim.g.vimtex_quickfix_ignore_filters = {
  "warning",
  "Underfull",
  "Overfull",
  "specifier changed to",
  "Token not allowed in a PDF string",
  "Package hyperref Warning",
}

-- Log filters
vim.g.vimtex_log_ignore = {
  "LaTeX Warning",
  "Missing",
  "Underfull",
  "Overfull",
  "specifier changed to",
  "Token not allowed in a PDF string",
}

-- Other settings
vim.g.vimtex_mappings_enabled = true
vim.g.tex_flavor = "latex"

-- Load VimTeX
vim.pack.add({
  "https://github.com/lervag/vimtex",
})
