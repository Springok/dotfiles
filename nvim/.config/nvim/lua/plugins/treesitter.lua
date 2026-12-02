-- https://www.lazyvim.org/plugins/treesitter
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/plugins/treesitter.lua

return {
  -- Treesitter is a new parser generator tool that we can
  -- use in Neovim to power faster and more accurate
  -- syntax highlighting.
  {
    -- `master` is archived and breaks on Neovim 0.12; `main` is the rewrite.
    -- Requires the `tree-sitter` CLI (brew install tree-sitter-cli).
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- main branch does not support lazy-loading
    build = ":TSUpdate",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
    },
    keys = {
      -- Neovim 0.12 has built-in treesitter incremental selection (`an` / `in`)
      { "<c-space>", "van", remap = true, desc = "Start incremental selection" },
      { "<c-space>", "an", mode = "x", remap = true, desc = "Increment selection" },
      { "<bs>", "in", mode = "x", remap = true, desc = "Decrement selection" },
    },
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "css",
        "clojure",
        "csv",
        "diff",
        "go",
        "git_config",
        "gitcommit",
        "gitignore",
        "html",
        "javascript",
        "jsdoc",
        "json",
        "lua",
        "luadoc",
        "luap",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "ruby",
        "scss",
        "sql",
        "ssh_config",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "xml",
        "yaml",
      },
      -- filetypes that also keep regex-based syntax highlighting
      additional_vim_regex_highlighting = { "ruby" },
    },
    config = function(_, opts)
      local ts = require("nvim-treesitter")
      ts.setup()
      ts.install(opts.ensure_installed)

      local regex_hl = {}
      for _, ft in ipairs(opts.additional_vim_regex_highlighting) do
        regex_hl[ft] = true
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end
          if regex_hl[args.match] then
            vim.bo[args.buf].syntax = "on"
          end
        end,
      })
    end,
  },

  -- Show context of the current function
  {
    "nvim-treesitter/nvim-treesitter-context",
    -- event = "LazyFile",
    enabled = true,
    opts = { mode = "cursor", max_lines = 0 },
    keys = {
      {
        "<leader>ut",
        function()
          local tsc = require("treesitter-context")
          tsc.toggle()
        end,
        desc = "Toggle Treesitter Context",
      },
    },
  },

  -- Automatically add closing tags for HTML and JSX
  {
    "windwp/nvim-ts-autotag",
    -- event = "LazyFile",
    opts = {},
  },
}
