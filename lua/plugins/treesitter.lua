return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    ensure_installed = { "rust", "python", "julia" },
    highlight = { enable = true },
  },
}
