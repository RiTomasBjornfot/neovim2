return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "night",
    on_highlights = function(hl, c)
      -- Distinct colors for functions, variables, and parameters.
      hl["@function"] = { fg = c.blue, bold = true }
      hl["@function.call"] = { fg = c.blue }
      hl["@method"] = { fg = c.cyan, bold = true }
      hl["@method.call"] = { fg = c.cyan }
      hl["@variable"] = { fg = c.yellow }
      hl["@variable.builtin"] = { fg = c.orange, italic = true }
      hl["@parameter"] = { fg = c.yellow }
      hl["@field"] = { fg = c.teal }
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
