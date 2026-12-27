#!/bin/sh
# Reproduce every computation in the paper. Needs GAP 4.12 or later on PATH as `gap`,
# and optionally the standalone ANUPQ program as `pq` (ANUPQ 3.3.1, built from
# https://github.com/gap-packages/anupq). Logs go to ./out/.
set -e
mkdir -p out
for p in 2 3 5 7; do gap -q verify_p$p.g < /dev/null > out/gap_p$p.log 2>&1; tail -n 2 out/gap_p$p.log; done
if command -v pq > /dev/null; then
  for f in anupq_p*.in; do pq -k < "$f" > "out/${f%.in}.log" 2>&1; grep -e completed -e "has order" "out/${f%.in}.log" | tail -n 1; done
fi
