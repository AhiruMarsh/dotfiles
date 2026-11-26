#!/bin/bash
# Symlink every file under home/ into $HOME, keeping the directory structure.
# Existing regular files are backed up as <file>.bak before being replaced.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${DOTFILES_DIR}/home"

[ -d "${SRC_DIR}" ] || exit 0

find "${SRC_DIR}" -type f ! -name '.gitkeep' -print0 | while IFS= read -r -d '' src; do
  rel="${src#"${SRC_DIR}/"}"
  dest="${HOME}/${rel}"
  mkdir -p "$(dirname "${dest}")"
  if [ -e "${dest}" ] && [ ! -L "${dest}" ]; then
    mv "${dest}" "${dest}.bak"
    echo "backup: ${dest} -> ${dest}.bak"
  fi
  ln -sfn "${src}" "${dest}"
  echo "link: ${dest} -> ${src}"
done
