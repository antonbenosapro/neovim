#!/bin/bash

echo "Setting up image preview in LazyVim..."

# Check if we're on an Arch-based system
if command -v pacman &> /dev/null; then
    echo "Detected Arch-based system."
    echo "Run the following command to install chafa:"
    echo "sudo pacman -S chafa"
elif command -v apt &> /dev/null; then
    echo "Detected Debian/Ubuntu system."
    echo "Run the following command to install chafa:"
    echo "sudo apt install chafa"
elif command -v yum &> /dev/null; then
    echo "Detected RedHat-based system."
    echo "Run the following command to install chafa:"
    echo "sudo yum install chafa"
else
    echo "Could not detect package manager. Please install chafa manually:"
    echo "For Arch: sudo pacman -S chafa"
    echo "For Debian/Ubuntu: sudo apt install chafa"
    echo "For RedHat/CentOS: sudo yum install chafa"
fi

echo ""
echo "After installing chafa, restart Neovim and open a Markdown file with image references."
echo "Images should appear directly in your terminal!"
echo ""
echo "Alternative backends you can install:"
echo "- ueberzug (for X11 terminals)"
echo "- w3m-img (for terminals supporting w3m)"
echo ""
echo "Note: You're using Ghostty terminal which has good image support, so chafa should work well."