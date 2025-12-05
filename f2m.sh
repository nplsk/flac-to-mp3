#!/bin/bash

# ============================================
# FLAC to MP3 Converter
# ============================================
# Convert FLAC files to high-quality MP3 (320kbps)
# Usage: f2m                    - convert all FLAC files in current directory
#        f2m <file.flac>        - convert single file
#        f2m <directory>        - convert all FLAC files in directory
# ============================================

f2m() {
  local target="${1:-.}"
  local count=0
  
  # Check if ffmpeg is installed
  if ! command -v ffmpeg &> /dev/null; then
    echo "Error: ffmpeg is not installed. Please install it first."
    echo "  macOS: brew install ffmpeg"
    echo "  Ubuntu/Debian: sudo apt-get install ffmpeg"
    echo "  Fedora: sudo dnf install ffmpeg"
    return 1
  fi
  
  # If it's a file, convert just that file
  if [ -f "$target" ]; then
    if [[ "$target" != *.flac ]]; then
      echo "Error: File must be a .flac file"
      return 1
    fi
    echo "Converting: $(basename "$target")"
    ffmpeg -i "$target" -codec:a libmp3lame -b:a 320k -map_metadata 0 "${target%.flac}.mp3" -y -loglevel error
    if [ $? -eq 0 ]; then
      echo "✓ Success: $(basename "${target%.flac}.mp3")"
    else
      echo "✗ Failed: $(basename "$target")"
      return 1
    fi
    return 0
  fi
  
  # If it's a directory (or no argument), convert all FLAC files
  if [ -d "$target" ]; then
    echo "Converting FLAC files to MP3 (320kbps) in: $target"
    for f in "$target"/*.flac; do
      if [ -f "$f" ]; then
        echo "Converting: $(basename "$f")"
        ffmpeg -i "$f" -codec:a libmp3lame -b:a 320k -map_metadata 0 "${f%.flac}.mp3" -y -loglevel error
        if [ $? -eq 0 ]; then
          ((count++))
          echo "✓ Success: $(basename "${f%.flac}.mp3")"
        else
          echo "✗ Failed: $(basename "$f")"
        fi
      fi
    done
    
    if [ $count -eq 0 ]; then
      echo "No FLAC files found in: $target"
    else
      echo "Conversion complete! Converted $count file(s)."
    fi
  else
    echo "Error: '$target' is not a valid file or directory"
    return 1
  fi
}

# If script is executed directly (not sourced), run the function
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  f2m "$@"
fi
