#!/bin/bash

# Installation script for f2m (FLAC to MP3 converter)

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
F2M_SCRIPT="$SCRIPT_DIR/f2m.sh"

# Detect shell
if [ -n "$ZSH_VERSION" ]; then
    SHELL_RC="$HOME/.zshrc"
    SHELL_NAME="zsh"
elif [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bash_profile" ]; then
        SHELL_RC="$HOME/.bash_profile"
    else
        SHELL_RC="$HOME/.bashrc"
    fi
    SHELL_NAME="bash"
else
    echo "Error: Unsupported shell. Please use bash or zsh."
    exit 1
fi

echo "Installing f2m (FLAC to MP3 converter)..."
echo ""

# Check if ffmpeg is installed
if ! command -v ffmpeg &> /dev/null; then
    echo "⚠️  Warning: ffmpeg is not installed."
    echo "   Please install ffmpeg first:"
    echo "   macOS: brew install ffmpeg"
    echo "   Ubuntu/Debian: sudo apt-get install ffmpeg"
    echo "   Fedora: sudo dnf install ffmpeg"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Check if already installed
if grep -q "source.*f2m.sh" "$SHELL_RC" 2>/dev/null || grep -q "f2m()" "$SHELL_RC" 2>/dev/null; then
    echo "⚠️  f2m appears to already be installed in $SHELL_RC"
    read -p "Do you want to reinstall? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    # Remove old installation
    sed -i.bak '/# FLAC to MP3 Converter/,/^}$/d' "$SHELL_RC" 2>/dev/null || true
    sed -i.bak '/source.*f2m.sh/d' "$SHELL_RC" 2>/dev/null || true
fi

# Add source line to shell RC
echo "" >> "$SHELL_RC"
echo "# FLAC to MP3 Converter (f2m)" >> "$SHELL_RC"
echo "source \"$F2M_SCRIPT\"" >> "$SHELL_RC"

echo "✅ Installation complete!"
echo ""
echo "The f2m function has been added to $SHELL_RC"
echo ""
echo "To use it, either:"
echo "  1. Restart your terminal, or"
echo "  2. Run: source $SHELL_RC"
echo ""
echo "Then you can use:"
echo "  f2m                    # Convert all FLAC files in current directory"
echo "  f2m file.flac          # Convert a single file"
echo "  f2m /path/to/directory # Convert all FLAC files in a directory"
echo ""
