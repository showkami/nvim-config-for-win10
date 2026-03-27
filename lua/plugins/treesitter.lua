return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "python", "c", "cpp", "javascript",
          "lua", "json", "yaml", "toml", "bash",
          "markdown", "markdown_inline", "html", "css",
        },
        highlight = { enable = true },
      })
    end,
  },
}
