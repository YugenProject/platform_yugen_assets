#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <codename> <image.webp|image.png>" >&2
  exit 1
fi

codename="${1#custom_}"
codename="$(printf '%s' "$codename" | tr '[:upper:]' '[:lower:]')"
if ! printf '%s' "$codename" | grep -Eq '^[a-z0-9_-]+$'; then
  echo "Error: invalid codename after lowercasing: '$codename'" >&2
  exit 1
fi

src="$2"
ext="$(printf '%s' "${src##*.}" | tr '[:upper:]' '[:lower:]')"
case "$ext" in
  webp|png) ;;
  *)
    echo "Error: image must be .webp or .png (got .$ext)" >&2
    exit 1
    ;;
esac

if [ ! -f "$src" ]; then
  echo "Error: file not found: $src" >&2
  exit 1
fi

repo_dir="$(cd "$(dirname "$0")" && pwd)"
dest="$repo_dir/$codename.$ext"

if [ -e "$dest" ]; then
  echo "Error: $dest already exists" >&2
  exit 1
fi

cp "$src" "$dest"
chmod 644 "$dest"

echo "Added $codename.$ext"
echo "Next steps:"
echo "  git checkout -b device/$codename"
echo "  git add $codename.$ext"
echo "  git commit -m \"devices: Add $codename\""
echo "  git push origin HEAD  # then open a PR"
