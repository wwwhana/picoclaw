#!/bin/bash
# PicoClaw - Claude Code session start hook
# Ensures Go environment is ready and project compiles

set -e

# Ensure Go is in PATH
export PATH="/usr/local/go/bin:$HOME/go/bin:$PATH"

echo "=== PicoClaw Session Start ==="

# Check Go installation
if ! command -v go &>/dev/null; then
  echo "WARNING: Go is not installed. Install Go 1.25+ to build this project."
  exit 0
fi

echo "Go version: $(go version)"

# Download dependencies
echo "Downloading dependencies..."
go mod download

# Verify build
echo "Verifying build..."
go build ./...

# Run tests
echo "Running tests..."
go test ./... 2>&1 || true

echo "=== Session ready ==="
