return {
  "lervag/vimtex",
  init = function()
    -- tectonic instead of latexmk, so no full TeX distribution is needed
    vim.g.vimtex_compiler_method = "tectonic"
    vim.g.vimtex_compiler_tectonic = {
      options = { "--synctex", "--keep-logs" },
    }
    -- Preview reloads the PDF on its own when it is rewritten
    vim.g.vimtex_view_method = "general"
    vim.g.vimtex_view_general_viewer = "open"
    vim.g.vimtex_view_general_options = "-a Preview @pdf"
  end,
}
