#!/bin/bash
# Deploy ~/Documents/techlearners to github.com/umesh87389/techlearners (GitHub Pages).
# Blood first: sitetools tests/check/lint + broken-link/sitemap check must pass.
# Refuses a dirty tree unless ALLOW_DIRTY=1 (then commits everything with $1 as message).
set -euo pipefail
cd "$(dirname "$0")"

export PATH="$HOME/.blood/bin:$PATH"
command -v blood >/dev/null 2>&1 || { echo "blood not found on PATH (expected \$HOME/.blood/bin/blood)" >&2; exit 1; }

echo "== Blood: test / check / lint =="
(cd blood-tools && blood test && blood check && blood lint && blood build -o /tmp/techlearners-sitetools)

echo "== Blood: site link + sitemap check =="
/tmp/techlearners-sitetools check .

if [ -n "$(git status --porcelain)" ]; then
  if [ "${ALLOW_DIRTY:-0}" != "1" ]; then
    echo "Working tree is dirty; commit first, or run ALLOW_DIRTY=1 ./deploy.sh \"message\"." >&2
    git status --short >&2
    exit 1
  fi
  git add -A
  git commit -m "${1:-Update site}"
fi

git pull --ff-only origin main
git push origin main
echo "Done. Site: https://www.techlearners.in/ (GitHub Pages deploys main/root)."
