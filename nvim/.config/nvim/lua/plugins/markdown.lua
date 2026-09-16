return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      { "<leader>tm", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
    },
    ---@module "render-markdown"
    ---@type render.md.UserConfig
    opts = {
      completions = {
        lsp = { enabled = true },
      },
    },
  },
}
