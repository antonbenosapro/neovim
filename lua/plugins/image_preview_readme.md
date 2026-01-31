# Image Preview in LazyVim

## Installation Notes

The image preview functionality requires an image display backend to work properly. The `image.nvim` plugin supports several backends:

1. **Ghostty terminal** (which you're using) - Has built-in image support
2. **Kitty terminal** - Native image support
3. **Chafa** - Works with most terminals
4. **Ueberzug** - X11 terminal image support
5. **W3m** - Terminal image support

## Installing Backend Support

For the best experience, install one of these backends:

### On Arch-based systems:
```bash
# For chafa (recommended for most terminals)
sudo pacman -S chafa

# Alternative options
sudo pacman -S ueberzug
```

### On Ubuntu/Debian:
```bash
sudo apt install chafa
# or
sudo apt install ueberzugpp  # newer version of ueberzug
```

## Features

- Automatic image preview in Markdown files when viewing images referenced in `![alt text](path/to/image.jpg)`
- Images scale to fit within your configured limits
- Remote images can be downloaded and displayed (if enabled)
- Integration with telescope for file browsing

## Configuration

The plugin is configured in `~/.config/nvim/lua/plugins/image_preview.lua`.

## Usage

Once installed, images in Markdown files will be displayed automatically when:
1. You open a Markdown file containing image references
2. You navigate to a line with an image reference
3. The image file exists at the specified path

## Troubleshooting

If images don't appear:
1. Check if you have a compatible image backend installed
2. Verify that the image file paths are correct
3. Restart Neovim after installing a backend
4. Run `:checkhealth image` to see backend detection status