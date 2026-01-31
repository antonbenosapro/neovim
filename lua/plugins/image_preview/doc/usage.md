# Image Preview in LazyVim

## Overview

This setup adds image preview functionality to your LazyVim configuration. When properly configured, images referenced in Markdown files will be displayed directly in your terminal.

## Installation

1. Install an image backend (required):
   ```bash
   # On Arch-based systems:
   sudo pacman -S chafa
   
   # On Debian/Ubuntu:
   sudo apt install chafa
   ```

2. Restart Neovim after installing the backend.

## Usage

1. Open a Markdown file containing image references:
   ```markdown
   ![Alt text](./path/to/image.jpg)
   ```

2. Navigate to the line containing the image reference
3. The image should appear directly in your terminal

## Configuration

The plugin is configured in `~/.config/nvim/lua/plugins/image_preview.lua` with these key settings:

- Images are displayed in Markdown files by default
- Maximum display size is limited to 50% of window width/height
- Remote images can be downloaded and displayed
- Integration with telescope is enabled

## Supported Terminals

- Ghostty (which you're using) - ✅ Good support
- Kitty - ✅ Native support
- Other terminals with chafa/ueberzug/w3m support

## Troubleshooting

If images don't appear:

1. Verify you have installed a backend (chafa, ueberzug, etc.)
2. Check that image file paths are correct
3. Ensure the image format is supported (JPG, PNG, GIF, etc.)
4. Try running `:checkhealth image` to see backend detection status
5. Restart Neovim after installing a backend

## Key Features

- Automatic image scaling to fit terminal
- Support for local and remote images
- Markdown integration
- Configurable display limits
- Clean integration with LazyVim