#!/bin/bash


APP_DIR="/home/kali/project"

# Output tarball name
OUTPUT="project.tar.gz"

# Files/folders to exclude
EXCLUDE1="node_modules"
EXCLUDE2=".git"

# Check files exist
if [ ! -f "$APP_DIR/main.sh" ]; then
    echo "ERROR: main.sh is missing"
    exit 1
fi

if [ ! -f "$APP_DIR/package.json" ]; then
    echo "ERROR: package.json is missing"
    exit 1
fi

# Create a tar.gz archive (skip node_modules and .git)
tar --exclude="$EXCLUDE1" --exclude="$EXCLUDE2" -czf "$OUTPUT" -C "$APP_DIR" .

# Generate checksum
sha256sum "$OUTPUT" > project.sha256

# Print  
echo "Package created: $(realpath "$OUTPUT")"
echo "Checksum file: $(realpath "project.sha256")"
