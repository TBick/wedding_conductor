#!/bin/bash

# Build script for Wedding Conductor
# Usage: ./build.sh [linux|windows|both]

set -e

TARGET="${1:-linux}"

# Create bin and hist directories if they don't exist
mkdir -p bin/hist

# Generate timestamp for this build
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

build_linux() {
    echo "Building for Linux..."

    # New build filename with timestamp
    NEW_BUILD="bin/conductor_${TIMESTAMP}"

    # Build new version
    ~/Odin/odin build src -out:"$NEW_BUILD" -debug

    # If build succeeded, archive old build (if exists)
    OLD_BUILD=$(ls -t bin/conductor_* 2>/dev/null | grep -v "$NEW_BUILD" | head -1)
    if [ -n "$OLD_BUILD" ]; then
        echo "Archiving previous build: $OLD_BUILD -> bin/hist/"
        mv "$OLD_BUILD" bin/hist/
    fi

    echo "✓ Linux build complete: $NEW_BUILD"
}

build_windows() {
    echo "Building for Windows..."

    # New build filenames with timestamp
    NEW_EXE="bin/conductor_${TIMESTAMP}.exe"
    NEW_PDB="bin/conductor_${TIMESTAMP}.pdb"

    # Convert paths to Windows format
    SRC_PATH=$(wslpath -w "$(pwd)/src")
    OUT_PATH=$(wslpath -w "$(pwd)/$NEW_EXE")

    # Call Windows Odin compiler directly with Windows paths
    /mnt/d/Library/Tools/Odin/dist/odin.exe build "$SRC_PATH" -out:"$OUT_PATH" -debug

    # If build succeeded, archive old builds (if exist)
    OLD_EXE=$(ls -t bin/conductor_*.exe 2>/dev/null | grep -v "$NEW_EXE" | head -1)
    if [ -n "$OLD_EXE" ]; then
        echo "Archiving previous build: $OLD_EXE -> bin/hist/"
        mv "$OLD_EXE" bin/hist/

        # Also move corresponding .pdb if it exists
        OLD_PDB="${OLD_EXE%.exe}.pdb"
        if [ -f "$OLD_PDB" ]; then
            mv "$OLD_PDB" bin/hist/
        fi
    fi

    echo "✓ Windows build complete: $NEW_EXE"
}

case "$TARGET" in
    linux)
        build_linux
        ;;
    windows)
        build_windows
        ;;
    both)
        build_linux
        build_windows
        ;;
    *)
        echo "Usage: $0 [linux|windows|both]"
        echo "  linux   - Build for Linux (default)"
        echo "  windows - Build for Windows using Windows Odin compiler"
        echo "  both    - Build for both platforms"
        exit 1
        ;;
esac

echo ""
echo "Build(s) complete!"
