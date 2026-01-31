# Image Preview Test

This is a test Markdown file to demonstrate image preview functionality.

## Local Image

![Local Image](./test-image.jpg)

## Remote Image

![Remote Image](https://example.com/sample-image.png)

## More Markdown Content

You can add more content here to test the image preview functionality. The `image.nvim` plugin will show images directly in your Neovim when:

1. You have a compatible terminal (like Ghostty, which you're using)
2. You have an image backend installed (chafa, ueberzug, etc.)
3. The image paths are correct

## Tips for Best Experience

- Use relative paths for local images
- Ensure image files exist at the specified paths
- Navigate to the line with the image reference to trigger preview
- The preview will automatically adjust to fit within your configured dimensions