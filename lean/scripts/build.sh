#!/usr/bin/env bash
# Build one Lake target, keep Lake's exit status, and fail on any warning other than
# "declaration uses 'sorry'" (sorry warnings are allowed only while lean/ALLOW_SORRY exists).
set -uo pipefail
target="${1:-SamplingBP}"
lake build "$target" 2>&1 | tee build.log
status=${PIPESTATUS[0]}
echo "build.log: $(wc -l < build.log) lines; last Built line: $(grep -n 'Built' build.log | tail -1 | cut -c1-120)"
if [ "$status" -ne 0 ]; then echo "lake build failed with status $status"; exit "$status"; fi
other=$(grep -E 'warning:' build.log | grep -v "declaration uses 'sorry'" || true)
sorries=$(grep -c "declaration uses 'sorry'" build.log || true)
if [ -n "$other" ]; then echo "Warnings other than sorry:"; echo "$other" | head -50; echo "count: $(echo "$other" | wc -l)"; exit 1; fi
if [ "$sorries" -gt 0 ] && [ ! -f ALLOW_SORRY ]; then echo "sorry warnings present without ALLOW_SORRY"; exit 1; fi
echo "No warnings other than sorry ($sorries sorry warnings)."
