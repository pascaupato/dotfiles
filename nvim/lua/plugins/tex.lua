-- LaTeX math images (snacks.image) — state of things:
--  * Needs herdr `kitty_graphics = true` (herdr/config.toml, [experimental]); without it
--    herdr drops the kitty graphics and only the placeholder glyph shows.
--  * snacks.lua: math font_size "normalsize" (default "Large" is too big) and a patch
--    for multi-line equations (middle lines stayed hidden with the cursor on them).
--  * queries/latex/images.scm: copy of the snacks query WITHOUT `inline_formula`, so
--    block math and \includegraphics render as images but inline $...$ stays as text.
--  * vimtex conceal is disabled below, otherwise ₑ/α leftovers show behind the images.
--
-- TODO: make inline math ($e$, $t$, $L_e$...) render as images too. NOT achieved yet:
--  - stock snacks forces inline math to 1 row and adds +2 cells of width, so single
--    letters came out stretched;
--  - sizing by real aspect ratio fixed the stretching, but "-trim" crops each image to
--    its ink, so a lone `e` filled the whole row and looked giant next to the text;
--  - dropping "-trim" + zero display skips (every image = 1 baselineskip tall) gave the
--    right size but the letters ended up squashed (width is rounded to whole cells).
--  Ideas: render inline math at its natural pixel size instead of forcing a 1-row cell
--  box, or fake it with unicode/conceal (vimtex conceal) for short formulas.
return {
  {
    "lervag/vimtex",
    enabled = vim.fn.has("mac") == 1, -- Preview/open viewer, Mac only
    init = function()
      -- snacks.image hides math with an extmark, but vimtex's own conceal (ₑ, α...)
      -- still draws leftovers of the source behind the image
      vim.g.vimtex_syntax_conceal_disable = 1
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
  },
  {
    -- standalone formatter, unlike latexindent it needs no TeX distribution
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        tex = { "tex-fmt" },
        plaintex = { "tex-fmt" },
      },
    },
  },
}
