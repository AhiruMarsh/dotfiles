#!/bin/bash
set -euxo pipefail

if gh auth status >/dev/null 2>&1; then
  gh auth setup-git
else
  echo "gh is not authenticated; skipping 'gh auth setup-git'"
fi
