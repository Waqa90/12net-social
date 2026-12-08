#!/usr/bin/env bash
# Create a new post folder from the template.
# Usage: ./scripts/new-post.sh <slug> [YYYY-MM-DD]
set -euo pipefail

slug="${1:?Usage: $0 <slug> [YYYY-MM-DD]}"
date="${2:-$(TZ=Pacific/Fiji date +%F)}"

if [[ ! "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Slug must be lowercase letters/numbers joined by '-', e.g. cctv-promo" >&2
  exit 1
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
dir="$root/posts/${date:0:4}/${date:5:2}/${date}-${slug}"

if [[ -e "$dir" ]]; then
  echo "Already exists: $dir" >&2
  exit 1
fi

mkdir -p "$dir"
sed "s/^date: YYYY-MM-DD /date: ${date} /" "$root/templates/post-template.md" > "$dir/post.md"
echo "Created ${dir#$root/}"
echo "Next: add image-1.jpg and fill in post.md"
