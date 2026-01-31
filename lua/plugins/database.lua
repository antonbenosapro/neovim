return {
  -- SQL LSP configuration
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sqlls = {
          enabled = true,
          settings = {
            sql = {
              database = "postgresql",
            },
          },
        },
      },
    },
  },

  -- SQL formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        sql = { "sqlfmt" },
      },
    },
  },

  -- Treesitter for SQL
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "sql",
      },
    },
  },

  -- Database UI and client
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = {
      "DBUI",
      "DBUIToggle",
      "DBUIAddConnection",
      "DBUIFindBuffer",
    },
    init = function()
      -- Your database connections
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_show_database_icon = 1

      -- Example PostgreSQL connection (update with your credentials)
      -- You can also set this via environment variable or .env file
      -- vim.g.dbs = {
      --   { name = 'local_postgres', url = 'postgresql://user:password@localhost:5432/dbname' },
      -- }
    end,
    keys = {
      { "<leader>db", "<cmd>DBUIToggle<cr>", desc = "Toggle Database UI" },
      { "<leader>df", "<cmd>DBUIFindBuffer<cr>", desc = "Find Database Buffer" },
      { "<leader>dr", "<cmd>DBUIRenameBuffer<cr>", desc = "Rename Database Buffer" },
      { "<leader>dq", "<cmd>DBUILastQueryInfo<cr>", desc = "Last Query Info" },
    },
  },

  -- SQL auto-completion
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "kristijanhusak/vim-dadbod-completion",
    },
    opts = function(_, opts)
      table.insert(opts.sources, { name = "vim-dadbod-completion" })
    end,
  },

  -- SQL syntax highlighting improvements
  {
    "nanotee/sqls.nvim",
    ft = { "sql" },
  },
}
