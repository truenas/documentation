#!/usr/bin/env bash
# DOCS-2737: decide whether the branch being built is the "latest" release branch.
#
# usage: resolve-latest.sh <current-branch> <pointer-file> <branch-list-file>
#   pointer-file      main's jenkins/latest.env (KEY=VALUE lines). May be missing/empty: latest is not enabled.
#   branch-list-file  one remote branch name per line (git ls-remote --heads, stripped).
#
# stdout: LATEST_TARGET=true|false  and  LATEST_MATCH=<branch or empty>
# exit 0 ok (including "not enabled"); exit 2 if LATEST_BRANCH is set but does not match exactly one version branch.
#
# Rule: match, don't parse (design section 5.2). A version branch matches when its dotted name is a
# component-wise prefix of LATEST_BRANCH, so "27", "27.0" and "27.0.1" all resolve to branch 27 and
# "25.10.5" resolves to 25.10. No truncation: it survives naming-scheme changes.
set -u
CUR=${1:?current branch}; PTR=${2:-}; LIST=${3:?branch list file}
want=""
if [ -n "$PTR" ] && [ -s "$PTR" ]; then
  want=$(sed -n 's/^[[:space:]]*LATEST_BRANCH[[:space:]]*=[[:space:]]*//p' "$PTR" | tr -d '\r' | sed 's/[[:space:]]*$//' | tail -n 1)
fi
if [ -z "$want" ]; then
  echo "LATEST_TARGET=false"; echo "LATEST_MATCH="; echo "latest not enabled (no LATEST_BRANCH)" >&2; exit 0
fi
matches=()
while IFS= read -r b; do
  b=$(echo "$b" | tr -d '\r'); [[ "$b" =~ ^[0-9]+(\.[0-9]+)*$ ]] || continue
  case ".$want." in ".$b."*) matches+=("$b");; esac     # dotted-component prefix
done < "$LIST"
if [ "${#matches[@]}" -ne 1 ]; then
  echo "ERROR: LATEST_BRANCH='$want' matched ${#matches[@]} version branches (${matches[*]:-none}); need exactly one." >&2
  echo "LATEST_TARGET=false"; echo "LATEST_MATCH="; exit 2
fi
if [ "${matches[0]}" = "$CUR" ]; then echo "LATEST_TARGET=true"; else echo "LATEST_TARGET=false"; fi
echo "LATEST_MATCH=${matches[0]}"
