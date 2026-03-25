#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f index.html ]; then
  echo "Missing index.html in $(pwd)" >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

git add index.html README.md setup-git.sh
if git diff --cached --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "Add Help & FAQ page for GitHub Pages"
fi

echo ""
echo "Next:"
echo "  1. Create an empty repo: https://github.com/new"
echo "  2. git remote add origin https://github.com/YOUR_USER/YOUR_REPO.git"
echo "  3. git push -u origin main"
echo "  4. Repo → Settings → Pages → Branch main, folder / (root)"
echo "  5. Open https://YOUR_USER.github.io/YOUR_REPO/"
