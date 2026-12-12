-- moonfly (bluz71). Previous: folke/tokyonight.nvim, style = "night"
return {
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
    init = function()
      -- use the terminal background (Ghostty #121212, Ashen-like) instead of moonfly's #080808
      vim.g.moonflyTransparent = true
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "moonfly" },
  },
}
