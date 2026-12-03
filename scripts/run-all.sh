#!/usr/bin/env bash
# Runs every example from inside its code folder. Skips files tagged "-- @skip-ci" and
# helper modules tagged "-- @module". Fails if any example crashes.
cd "$(dirname "$0")/../lessons" || exit 1
fail=0
for f in */code/*.lua; do
  if grep -q -e "-- @skip-ci" -e "-- @module" "$f"; then echo "SKIP $f"; continue; fi
  dir=$(dirname "$f"); base=$(basename "$f")
  if (cd "$dir" && timeout 60 lua "$base" < /dev/null > /dev/null 2>&1); then echo "OK   $f"; else echo "FAIL $f"; fail=1; fi
done
exit $fail
