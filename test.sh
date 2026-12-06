#!/bin/sh
# Tests for Indonesia in One Line — u-rainaaprilia-indonesia-in-one-line-13ce195d
# Verifies: single line, <=280 chars, no trailing newline, deterministic
# output, output matches line.txt, no personal information.
# Note: the line is ASCII-only, 156 characters = 156 bytes;
# character count is checked with python3.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
BYTES=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "156 chars, <= 280" test "$CHARS" -le 280
check "char count is 156" test "$CHARS" -eq 156
check "byte count is 156 (ASCII only)" test "$BYTES" -eq 156
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "mountains: mentions Bromo" grep -q "Bromo" line.txt
check "sulfur smell: mentions sulfur" grep -q "sulfur" line.txt
check "food: mentions satay smoke" grep -q "satay smoke" line.txt
check "coffee man: mentions thermos" grep -q "thermos" line.txt
check "punch: volcano clearing its throat" grep -q "clearing its throat" line.txt
check "one scene: mentions Bromo sunrise" grep -q "sunrise on Bromo" line.txt

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/indonesia-out1 /tmp/indonesia-out2
MAKEFUN_OUTPUT_DIR=/tmp/indonesia-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/indonesia-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/indonesia-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/indonesia-out1/entry.txt /tmp/indonesia-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/indonesia-out1/entry.txt line.txt
check "entry.txt is 156 bytes" test "$(wc -c < /tmp/indonesia-out1/entry.txt | tr -d ' ')" -eq 156
check "entry.txt is a single line" test "$(grep -c '' /tmp/indonesia-out1/entry.txt)" -eq 1

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
