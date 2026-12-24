#!/usr/bin/env bash
# DOCS-2737: write the deploy manifest for the latest build.
#
# usage: make-latest-manifest.sh <public-dir> <content-dir> [owned-by-main ...]
# stdout: one rsync-anchored exclude per line ("/shares", ..., "/pagefind-latest").
#
# Sections come from the content directories (lowercased, as Hugo publishes them) that actually built
# into <public-dir> with an index.html, minus the sections `main` owns (default: search).
# NOT derived from PAGEFIND_GLOB, which is a search-scope list and omits sections (design section 5.4).
# The same file feeds `main`'s rsync --exclude-from and docs-latest-to-prod.sh (strip the leading "/").
set -eu
PUB=${1:?public dir}; CONTENT=${2:?content dir}; shift 2
OWNED=("$@"); [ "${#OWNED[@]}" -gt 0 ] || OWNED=(search)
out=()
for d in "$CONTENT"/*/; do
  s=$(basename "$d" | tr 'A-Z' 'a-z')
  case "$s" in _*|.*) continue;; esac
  for o in "${OWNED[@]}"; do [ "$s" = "$o" ] && continue 2; done
  [ -f "$PUB/$s/index.html" ] && out+=("/$s")
done
[ "${#out[@]}" -gt 0 ] || { echo "ERROR: no product sections found in $PUB" >&2; exit 1; }
[ -d "$PUB/pagefind" ] && out+=("/pagefind-latest")      # symlink to latest/pagefind, created by the deploy script
printf '%s\n' "${out[@]}" | LC_ALL=C sort
