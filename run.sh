#!/bin/bash

# Run the latest build

LATEST_LINUX=$(ls -t bin/conductor_* 2>/dev/null | grep -v "\.exe$" | head -1)

if [ -z "$LATEST_LINUX" ]; then
    echo "No Linux build found. Run ./build.sh first."
    exit 1
fi

echo "Running latest build: $LATEST_LINUX"
exec "./$LATEST_LINUX"
