return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local wk = require("which-key")
      wk.setup()
      wk.add({
        { "<leader>f", group = "Find" },
        { "<leader>h", group = "Git hunk" },
        { "<leader>c", group = "Code" },
        { "<leader>r", group = "Rename" },
      })
    end,
  },
}
