# Testing Image Preview in LazyVim

## Quick Test Instructions

1. Open the test Markdown file:
   ```bash
   nvim test_image_markdown.md
   ```

2. Once the file opens in Neovim:
   - Navigate to any line containing an image reference (lines with `![...]`)
   - The image should appear directly in your terminal
   - Move away from the line to see the image disappear
   - The image will scale to fit within your configured limits

3. If images don't appear:
   - Make sure you restarted Neovim after installing chafa
   - Check that the image file paths are correct
   - Run `:checkhealth image` in Neovim to verify the plugin status

## Expected Behavior

- When your cursor is on a line with an image reference like `![Test Image](test_images/test_image.png)`, the image should appear in your terminal
- The image will be scaled appropriately to fit in your terminal window
- Moving to a different line should remove the image preview

## Troubleshooting

If you encounter issues:
1. Ensure chafa is properly installed (`chafa --version` should work)
2. Restart Neovim completely after installing chafa
3. Verify the image file exists at the specified path
4. Check LazyVim health with `:checkhealth image` inside Neovim

## Note

The image preview plugin is now integrated into your LazyVim setup and will work automatically with all Markdown files containing image references.