#!/usr/bin/env bash
# Check whether an image has already been used in any post.
# Usage: ./scripts/check-duplicate.sh <image-file>
# Exit code: 0 = no duplicate, 2 = duplicate found.
set -euo pipefail

img="${1:?Usage: $0 <image-file>}"
[[ -f "$img" ]] || { echo "File not found: $img" >&2; exit 1; }

root="$(cd "$(dirname "$0")/.." && pwd)"
hash="$(sha256sum "$img" | cut -d' ' -f1)"
echo "Fingerprint (image_sha256): $hash"

found=0
while IFS= read -r -d '' f; do
  [[ "$(realpath "$f")" == "$(realpath "$img")" ]] && continue
  if [[ "$(sha256sum "$f" | cut -d' ' -f1)" == "$hash" ]]; then
    dir="$(dirname "$f")"
    status="$(grep -m1 '^status:' "$dir/post.md" 2>/dev/null | awk '{print $2}' || true)"
    echo "DUPLICATE: already used in ${f#$root/} (status: ${status:-unknown})"
    found=1
  fi
done < <(find "$root/posts" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.gif' \) -print0)

# Also catch the fingerprint recorded in any post.md
if grep -rl "image_sha256:.*$hash" "$root/posts" --include=post.md 2>/dev/null | grep -v "^$(dirname "$(realpath "$img")")/" ; then
  found=1
fi

if [[ $found -eq 1 ]]; then
  echo "Stop: ask Waqa before posting this image again (see docs/no-duplicates-sop.md)."
  exit 2
fi
echo "OK: image not used before."
