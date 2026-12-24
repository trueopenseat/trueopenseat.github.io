#!/usr/bin/env bash
# Builds the site into a temporary directory and checks the result.
# Usage: scripts/check.sh [path-to-zola]
set -euo pipefail

zola="${1:-zola}"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT

"$zola" --root "$root" build --output-dir "$out/public" >/dev/null
site="$out/public"
failures=0

fail() {
  echo "FAIL: $1"
  failures=$((failures + 1))
}

exists() { [ -f "$site/$1" ] || fail "$1 was not built"; }
absent() { [ ! -e "$site/$1" ] || fail "$1 was built but must not be"; }
contains() { grep -qF -- "$2" "$site/$1" || fail "$1 does not contain: $2"; }
lacks() { ! grep -qF -- "$2" "$site/$1" || fail "$1 contains: $2"; }

# Skeleton
exists index.html
exists 404.html
exists style.css
# Tera writes "/" and "'" in text as HTML entities.
contains index.html "&#x2F;əu.pən&#x27;si:t&#x2F;"

# Home and manifesto
contains index.html "fair offer"
if grep -q '^draft = true' "$root/content/manifesto.md"; then
  absent manifesto/index.html
  if grep -rlE 'href="[^"]*/manifesto/"' "$site" --include='*.html'; then
    fail "a page links to the unpublished manifesto"
  fi
else
  exists manifesto/index.html
  contains index.html "/manifesto/"
fi

# Products: every file of content/products/ has a page and a card on both lists.
for file in "$root"/content/products/*.md; do
  product="$(basename "$file" .md)"
  [ "$product" = "_index" ] && continue
  exists "products/$product/index.html"
  contains index.html "/products/$product/\""
  contains products/index.html "/products/$product/\""
done
lacks products/studio/index.html "github.com/trueopenseat/openseat-studio"
contains products/hub/index.html "https://trueopenseat.github.io/openseat/"
lacks products/hub/index.html "×"

# Blog, tags, feed
exists blog/index.html
exists blog/hello/index.html
exists tags/index.html
exists tags/announcements/index.html
exists atom.xml
contains index.html "/blog/hello/"
entries="$(grep -c '<entry' "$site/atom.xml" || true)"
posts="$(find "$root/content/blog" -name '*.md' ! -name '_index.md' | wc -l)"
[ "$entries" -eq "$posts" ] || fail "atom.xml has $entries entries for $posts posts"

# Nothing is loaded from another host, and the site ships no JavaScript.
if grep -rnE '(src|srcset)="https?://|<link[^>]+href="https?://|url\(["'"'"']?https?://|@import' \
    "$site" --include='*.html' --include='*.css' | grep -v 'href="https://trueopenseat.github.io/'; then
  fail "a page loads a resource from another host"
fi
# blog/page/1/ is Zola's own redirect to the first page of the blog.
if grep -rl '<script' "$site" --include='*.html' | grep -v '/blog/page/1/index.html$'; then
  fail "a page contains a script"
fi

if [ "$failures" -gt 0 ]; then
  echo "$failures check(s) failed"
  exit 1
fi
echo "All checks passed"
