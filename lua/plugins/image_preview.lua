return {
  {
    "3rd/image.nvim",
    -- FIX: Only enable if explicitly set to 1. Default to false to avoid startup errors.
    enabled = vim.g.neovim_image_enabled == 1,
    opts = {
      -- backend = "auto", -- Removed to allow plugin default or avoid "module not found" error
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = true,
          only_render_image_at_cursor = false,
          filetypes = { "markdown", "vimwiki", "mde", "text", "rmd" },
        },
        telescope = {
          enabled = true,
        },
      },
      max_width = nil,
      max_height = nil,
      max_width_window_percentage = 50,
      max_height_window_percentage = 50,
      window_overlap_clear_enable = false, 
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
    -- Update cond as well to match enabled logic
    cond = function()
      return vim.g.neovim_image_enabled == 1 and (vim.g.started_by_firenvim == nil or vim.g.started_by_firenvim == 0)
    end,
  },
}
