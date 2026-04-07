#!/bin/bash
# Install harness-init skill to OpenCode skill directory
# Usage: bash install.sh [--user|--project]
#   --user    Install to ~/.agents/skills/ (default, global)
#   --project Install to ./.agents/skills/ (current project only)

set -e

SKILL_NAME="harness-init"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skill"

if [ "$1" = "--project" ]; then
    TARGET_DIR="$(pwd)/.agents/skills/$SKILL_NAME"
    echo "Installing to project: $TARGET_DIR"
else
    TARGET_DIR="$HOME/.agents/skills/$SKILL_NAME"
    echo "Installing to user: $TARGET_DIR"
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: skill/ directory not found in $SCRIPT_DIR"
    exit 1
fi

mkdir -p "$TARGET_DIR/references"

cp "$SOURCE_DIR/SKILL.md" "$TARGET_DIR/SKILL.md"
cp "$SOURCE_DIR/references/"* "$TARGET_DIR/references/"

echo "Installed $SKILL_NAME to $TARGET_DIR"
echo "Verify: $(ls "$TARGET_DIR/SKILL.md" | head -1)"
