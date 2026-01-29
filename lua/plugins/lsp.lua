return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = true,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      automatic_installation = false,
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "williamboman/mason-lspconfig.nvim" },
    config = function()
      -- Enable servers (configs are provided by nvim-lspconfig via vim.lsp.config).
      vim.lsp.enable({ "rust_analyzer", "pyright", "julials" })

      -- Diagnostics: float for current line, list for all messages.
      vim.keymap.set("n", "<leader>e", function()
        local bufnr = vim.api.nvim_get_current_buf()
        local winid = vim.b[bufnr].diag_float_winid
        if winid and vim.api.nvim_win_is_valid(winid) then
          vim.api.nvim_win_close(winid, true)
          vim.b[bufnr].diag_float_winid = nil
        else
          local _, new_winid = vim.diagnostic.open_float(nil, { scope = "line", focus = false })
          vim.b[bufnr].diag_float_winid = new_winid
        end
      end, { desc = "Diagnostics: toggle line" })
      vim.keymap.set("n", "<leader>E", function()
        vim.diagnostic.setloclist()
        vim.cmd("lopen")
      end, { desc = "Diagnostics: list" })
    end,
  },
}
