#!/bin/zsh
# publish — commit and push all changes to sjtracey.com
# Usage: publish "note title or description"
# Example: publish "Beginning of Infinity — memes chapter"

MESSAGE="${1:-update}"

cd "$(dirname "$0")"

git add -A

if git diff --cached --quiet; then
  echo "Nothing to publish — no changes staged."
  exit 0
fi

git commit -m "$MESSAGE"
git push

echo ""
echo "✓ Live on sjtracey.com in ~60 seconds."
