return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-path",
    },
    config = function()
      local cmp = require("cmp")

      vim.g.cmp_enabled = true
      vim.api.nvim_create_user_command("CmpToggle", function()
        vim.g.cmp_enabled = not vim.g.cmp_enabled
        if vim.g.cmp_enabled then
          vim.notify("Completion: ON")
        else
          vim.notify("Completion: OFF")
          cmp.close()
        end
      end, {})

      vim.keymap.set("n", "<leader>c", "<cmd>CmpToggle<CR>", { desc = "Toggle completion" })

      cmp.setup({
        enabled = function()
          return vim.g.cmp_enabled
        end,
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Esc>"] = cmp.mapping.abort(),
        }),
        sources = {
          { name = "nvim_lsp" },
          { name = "buffer" },
          { name = "path" },
        },
      })
    end,
  },
}
