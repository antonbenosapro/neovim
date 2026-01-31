return {
  {
    "dhruvasagar/vim-table-mode",
    config = function()
      -- Automatically enable table mode for Markdown files
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function()
          vim.b.table_mode_corner = "|"
          vim.cmd("TableModeEnable")
        end,
      })
    end,
  },
}
