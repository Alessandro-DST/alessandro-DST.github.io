#!/usr/bin/env bash
# Turn every blog/*.md post into a finished HTML page next to it.
# Files starting with "_" (like _new-post.md) are skipped.
#
#   ./blog/build.sh            build all posts
#   ./blog/build.sh my-post    build only blog/my-post.md
#
# For each post it also prints the line to paste into the list on blog.html.
set -euo pipefail
cd "$(dirname "$0")"

command -v pandoc >/dev/null || { echo "pandoc is not installed: sudo apt install pandoc" >&2; exit 1; }

if [ $# -gt 0 ]; then posts=("${1%.md}.md"); else posts=(*.md); fi

for md in "${posts[@]}"; do
  [ -e "$md" ] || { echo "no such post: blog/$md" >&2; exit 1; }
  case "$md" in _*) continue ;; esac
  slug="${md%.md}"
  pandoc "$md" --from markdown --to html5 --template .templates/post.html \
    --no-highlight --wrap=preserve -V slug="$slug" -o "$slug.html"
  echo "built blog/$slug.html"
  echo "  list line for blog.html:"
  pandoc "$md" --from markdown --to html5 --template .templates/list-item.html --wrap=none -V slug="$slug" | sed 's/^/    /'
done
