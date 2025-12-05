# FLAC to MP3 Converter (f2m)

A simple, fast bash script to convert FLAC audio files to high-quality MP3 format (320kbps) while preserving metadata.

## Features

- 🎵 Converts FLAC files to MP3 at 320kbps quality
- 📁 Batch conversion support (entire directories)
- 🏷️ Preserves metadata (tags, album art, etc.)
- ✅ Simple command-line interface
- 🚀 Fast and efficient

## Prerequisites

- **ffmpeg** must be installed on your system
- Bash shell (version 4.0 or higher)

### Installing ffmpeg

**macOS:**
```bash
brew install ffmpeg
```

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install ffmpeg
```

**Fedora/RHEL:**
```bash
sudo dnf install ffmpeg
```

**Windows (using Chocolatey):**
```bash
choco install ffmpeg
```

## Installation

### Option 1: Install as a shell function (Recommended)

1. Clone or download this repository:
```bash
git clone https://github.com/yourusername/flac-to-mp3.git
cd flac-to-mp3
```

2. Add the function to your shell configuration:

**For Bash (`~/.bashrc` or `~/.bash_profile`):**
```bash
source /path/to/flac-to-mp3/f2m.sh
```

**For Zsh (`~/.zshrc`):**
```bash
source /path/to/flac-to-mp3/f2m.sh
```

3. Reload your shell configuration:
```bash
source ~/.zshrc  # or ~/.bashrc
```

### Option 2: Install as a standalone script

1. Make the script executable:
```bash
chmod +x f2m.sh
```

2. Add to your PATH (optional):
```bash
sudo cp f2m.sh /usr/local/bin/f2m
chmod +x /usr/local/bin/f2m
```

3. Use it directly:
```bash
./f2m.sh [file or directory]
# or if in PATH:
f2m [file or directory]
```

## Usage

### Convert all FLAC files in current directory:
```bash
f2m
```

### Convert a single FLAC file:
```bash
f2m song.flac
```

### Convert all FLAC files in a specific directory:
```bash
f2m /path/to/music/folder
```

## Examples

```bash
# Convert all FLAC files in current directory
$ f2m
Converting FLAC files to MP3 (320kbps) in: .
Converting: album-track-01.flac
✓ Success: album-track-01.mp3
Converting: album-track-02.flac
✓ Success: album-track-02.mp3
Conversion complete! Converted 2 file(s).

# Convert a single file
$ f2m my-song.flac
Converting: my-song.flac
✓ Success: my-song.mp3

# Convert files in a specific directory
$ f2m ~/Music/Albums/MyAlbum
Converting FLAC files to MP3 (320kbps) in: ~/Music/Albums/MyAlbum
Converting: track1.flac
✓ Success: track1.mp3
...
```

## Technical Details

- **Audio Codec:** libmp3lame
- **Bitrate:** 320kbps (high quality)
- **Metadata:** Preserved from source FLAC files
- **Output:** MP3 files with same name as source (`.flac` → `.mp3`)

## Troubleshooting

### "ffmpeg is not installed"
Install ffmpeg using the instructions in the Prerequisites section above.

### "File must be a .flac file"
Make sure you're providing a file with the `.flac` extension.

### "No FLAC files found"
The script didn't find any `.flac` files in the specified directory. Check that:
- The directory path is correct
- The files have the `.flac` extension (case-sensitive)
- You have read permissions for the directory

## License

This project is open source and available under the MIT License.

## Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the issues page.

## Author

Created with ❤️ for music lovers who want to convert their FLAC collections to MP3.
