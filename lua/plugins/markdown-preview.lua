return {
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    keys = {
      { "<leader>cp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown Preview" },
    },
    config = function()
      vim.g.mkdp_auto_start = 0
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_refresh_slow = 0
      vim.g.mkdp_command_for_external_browser = "brave"
      vim.g.mkdp_browser = "brave"
      vim.g.mkdp_echo_preview_url = 1
      vim.g.mkdp_page_title = '「${name}」'
      vim.g.mkdp_filetypes = { "markdown" }
    end,
  },
}
