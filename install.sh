#!/bin/bash

GREEN='\033[0;32m'
GRAY='\033[0;90m'
RED='\033[0;31m'
RESET='\033[0m'

cd "$(dirname "$0")" || exit 1

find . ! -name install.sh ! -path "./.git/*" -type f -print0 |
while IFS= read -r -d '' f; do
    f="${f#./}"
    src="$PWD/$f"
    dest="$HOME/$f"
    if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$src" ]; then
        echo -e "${GREEN}✓ already linked:${RESET} $dest"
    elif err=$( { mkdir -p "$(dirname "$dest")" && ln -fs "$src" "$dest"; } 2>&1); then
        echo -e "${GREEN}✓ linked:${RESET} $dest -> $src"
    else
        echo -e "${RED}✗ failed:${RESET} $dest -> $src\n  ${GRAY}$err${RESET}"
    fi
done

# deploy the yazi plugins pinned in .config/yazi/package.toml
command -v ya >/dev/null && ya pkg install
