return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.6",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>t", "<cmd>Telescope live_grep<CR>", desc = "Telescope live_grep" },
  },
}
