return {
  { url = "ssh://git@gitlab.abagile.com:7788/abagile/vim-abagile.git" },

  {
    "Wansmer/treesj",
    config = function()
      require("treesj").setup({
        max_join_length = 500
      })
    end,
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
    -- use opts = {} for passing setup options
    -- this is equalent to setup({}) function
  },

  "tpope/vim-repeat",
  {
    "kylechui/nvim-surround",
    version = "*", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({
        -- Configuration here, or leave empty to use defaults
      })
    end
  },
  {
    "junegunn/vim-easy-align",
    config = function()
      -- default ignore comment and string
      vim.g.easy_align_ignore_groups = {}
    end
  },

  "austintaylor/vim-indentobject",

  -- Commenting
  -- 'tomtom/tcomment_vim'
  {
    "numToStr/Comment.nvim",
    opts = {
      -- add any options here
    },
    lazy = false,
  },

  -- search and replace
  "nvim-pack/nvim-spectre",

  "vim-test/vim-test",

  "christoomey/vim-tmux-runner",
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    -- lazy.nvim sets the `keys` mappings below *before* sourcing the plugin, so
    -- without this the plugin's default <C-hjkl> maps clobber the herdr-aware ones.
    init = function() vim.g.tmux_navigator_no_mappings = 1 end,
    -- Inside herdr ($HERDR_PANE_ID set): move between nvim splits, and at an
    -- nvim edge hand off to herdr's pane focus. Herdr forwards ctrl+hjkl to
    -- nvim via ~/.config/herdr/navigate.sh. Outside herdr: plain tmux navigator.
    keys = (function()
      local function nav(wincmd, dir, tmux_cmd)
        return function()
          local in_herdr, in_rex = vim.env.HERDR_PANE_ID, vim.env.REX_BLOCK
          if not (in_herdr or in_rex) then return vim.cmd(tmux_cmd) end
          local win = vim.api.nvim_get_current_win()
          vim.cmd("wincmd " .. wincmd)
          if vim.api.nvim_get_current_win() == win then
            if in_herdr then
              vim.system({ vim.env.HERDR_BIN_PATH or "herdr", "pane", "focus", "--current", "--direction", dir })
            else
              local rex = vim.env.REX_BIN_DIR and (vim.env.REX_BIN_DIR .. "/rex") or "rex"
              vim.system({ rex, "focus", dir })
            end
          end
        end
      end
      return {
        { "<c-h>", nav("h", "left", "TmuxNavigateLeft"), desc = "Navigate left (nvim/herdr/tmux)" },
        { "<c-j>", nav("j", "down", "TmuxNavigateDown"), desc = "Navigate down (nvim/herdr/tmux)" },
        { "<c-k>", nav("k", "up", "TmuxNavigateUp"), desc = "Navigate up (nvim/herdr/tmux)" },
        { "<c-l>", nav("l", "right", "TmuxNavigateRight"), desc = "Navigate right (nvim/herdr/tmux)" },
        { "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>" },
      }
    end)(),
  },

  -- Git
  "tpope/vim-fugitive",
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",  -- required
      "sindrets/diffview.nvim", -- optional - Diff integration
    },
    config = function()
      require("neogit").setup({
        kind = "vsplit",
      })
    end,
  },
  -- "f-person/git-blame.nvim",
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "│" },
          change = { text = "│" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
          untracked = { text = "┆" },
        },
        signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
        numhl = false,     -- Toggle with `:Gitsigns toggle_numhl`
        linehl = false,    -- Toggle with `:Gitsigns toggle_linehl`
        word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
        watch_gitdir = {
          interval = 1000,
          follow_files = true,
        },
        attach_to_untracked = true,
        current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
        current_line_blame_opts = {
          virt_text = true,
          virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
          delay = 1000,
          ignore_whitespace = false,
        },
        sign_priority = 6,
        update_debounce = 100,
        status_formatter = nil, -- Use default
        max_file_length = 40000,
        preview_config = {
          -- Options passed to nvim_open_win
          border = "single",
          style = "minimal",
          relative = "cursor",
          row = 0,
          col = 1,
        },
      })
    end,
  },
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = {
      { "<leader>lg", "<cmd>LazyGit<cr>", desc = "Open lazy git" },
    },
  },

  -- Ruby
  "tpope/vim-rails", -- only load when opening Ruby file
  "tpope/vim-bundler",
  "kchmck/vim-coffee-script",
  "slim-template/vim-slim",

  -- Clojure
  "gpanders/nvim-parinfer",
  "tpope/vim-sexp-mappings-for-regular-people",
  "clojure-vim/vim-jack-in",

  {
    "Olical/conjure",
    config = function()
      vim.g["conjure#log#hud#width"] = 0.7
      vim.g["conjure#log#hud#height"] = 0.7
      vim.g["conjure#log#hud#anchor"] = "SE"
      vim.g["conjure#highlight#enable"] = "true"
      vim.g["conjure#log#botright"] = "true"
    end
  },
  {
    "guns/vim-sexp",
    config = function()
      vim.g.sexp_enable_insert_mode_mappings = 0
    end
  },
  -- Navigation
  {
    "tpope/vim-projectionist",
    ft = {"clojure", "go"}
  },
  "tpope/vim-unimpaired",
  {
    'stevearc/aerial.nvim',
    opts = {},
    -- Optional dependencies
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons"
    },
  }
}
