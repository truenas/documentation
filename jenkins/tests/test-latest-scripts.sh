#!/usr/bin/env bash
# Tests for resolve-latest.sh and make-latest-manifest.sh. Run from the repo root.
set -u; R=$(cd "$(dirname "$0")/../.." && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; P=0; F=0
chk(){ if [ "$2" = "$3" ]; then P=$((P+1)); else F=$((F+1)); echo "FAIL $1: got [$2] want [$3]"; fi; }
printf '27\n26\n25.10\n25.04\n24.10\n13.0\n3.0\nmain\nnightly\nDOCS-1-x\n' > $T/b
res(){ bash $R/jenkins/resolve-latest.sh "$1" "$2" $T/b 2>/dev/null | tr '\n' ' '; }
echo "LATEST_BRANCH=27" > $T/p27; echo "LATEST_BRANCH=27.0.1" > $T/p2701; echo "LATEST_BRANCH=25.10.5" > $T/p2510
chk "27 on 27"       "$(res 27 $T/p27)"   "LATEST_TARGET=true LATEST_MATCH=27 "
chk "26 on 27 ptr"   "$(res 26 $T/p27)"   "LATEST_TARGET=false LATEST_MATCH=27 "
chk "27.0.1 -> 27"   "$(res 27 $T/p2701)" "LATEST_TARGET=true LATEST_MATCH=27 "
chk "25.10.5 -> 25.10 (no 25.1 / 25 confusion)" "$(res 25.10 $T/p2510)" "LATEST_TARGET=true LATEST_MATCH=25.10 "
chk "no pointer file" "$(res 27 $T/missing)" "LATEST_TARGET=false LATEST_MATCH= "
: > $T/empty; chk "empty file" "$(res 27 $T/empty)" "LATEST_TARGET=false LATEST_MATCH= "
echo "LATEST_BRANCH=99" > $T/p99; bash $R/jenkins/resolve-latest.sh 27 $T/p99 $T/b >/dev/null 2>&1; chk "zero match fails (exit 2)" "$?" "2"
printf '27\n27.0\n' > $T/b2; echo "LATEST_BRANCH=27.0.1" > $T/p; bash $R/jenkins/resolve-latest.sh 27 $T/p $T/b2 >/dev/null 2>&1; chk "multiple match fails (exit 2)" "$?" "2"
printf 'LATEST_BRANCH = 27 \r\nLATEST_ENABLED=false\r\n' > $T/pcr; chk "CRLF + spaces" "$(res 27 $T/pcr)" "LATEST_TARGET=true LATEST_MATCH=27 "
mkdir -p $T/c/Shares $T/c/Storage $T/c/search $T/c/_includes $T/c/PrintPreview $T/pub/shares $T/pub/storage $T/pub/search $T/pub/printpreview $T/pub/pagefind
touch $T/pub/shares/index.html $T/pub/storage/index.html $T/pub/search/index.html $T/pub/printpreview/index.html
chk "manifest" "$(bash $R/jenkins/make-latest-manifest.sh $T/pub $T/c | tr '\n' ' ')" "/pagefind-latest /printpreview /shares /storage "
echo "passed=$P failed=$F"; [ $F -eq 0 ]
