#!/usr/bin/env bash
set -u; R=$(cd "$(dirname "$0")/../.." && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; P=0; F=0
v(){ bash $R/jenkins/validate-latest-manifest.sh "$1" >/dev/null 2>&1; echo $?; }
chk(){ if [ "$2" = "$3" ]; then P=$((P+1)); else F=$((F+1)); echo "FAIL $1: got $2 want $3"; fi; }
printf '/shares\n/storage\n/pagefind-latest\n/network\n' > $T/ok;        chk "valid" "$(v $T/ok)" 0
printf '/shares\r\n/storage\r\n' > $T/crlf;                              chk "CRLF valid" "$(v $T/crlf)" 0
: > $T/empty;                                                           chk "empty" "$(v $T/empty)" 1
chk "missing" "$(v $T/none)" 1
printf '/shares\n/\n' > $T/root;                                        chk "bare slash" "$(v $T/root)" 2
printf '/shares\n/*\n' > $T/star;                                       chk "wildcard" "$(v $T/star)" 2
printf '/shares\n/a/b\n' > $T/nest;                                     chk "nested path" "$(v $T/nest)" 2
printf 'shares\n' > $T/noslash;                                         chk "no leading slash" "$(v $T/noslash)" 2
printf '/shares\n\n' > $T/blank;                                        chk "blank line" "$(v $T/blank)" 2
echo "passed=$P failed=$F"; [ $F -eq 0 ]
