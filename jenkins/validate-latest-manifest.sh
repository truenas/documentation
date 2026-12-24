#!/usr/bin/env bash
# DOCS-2737: sanity-check the latest deploy manifest before it is used as rsync --exclude-from.
# usage: validate-latest-manifest.sh <manifest-file>
# Every line must be a single anchored top-level name ("/shares", "/pagefind-latest"). A stray "/", "*" or
# nested path in this file would silently change what `main`'s --delete may remove, so reject anything else.
# exit 0 valid and non-empty; exit 1 empty/missing; exit 2 contains an invalid line.
set -u
F=${1:?manifest file}
[ -s "$F" ] || { echo "manifest missing or empty: $F" >&2; exit 1; }
if bad=$(tr -d '\r' < "$F" | grep -n -v -E '^/[A-Za-z0-9][A-Za-z0-9._-]*$'); then
  echo "invalid manifest line(s):" >&2; echo "$bad" >&2; exit 2
fi
exit 0
