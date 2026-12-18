#!/usr/bin/env bash
# Run from the Formal root. Stop valid calls at the first setup command.
set -euo pipefail
launcher=tests/parsing/subsettrans/proof-checks.sh
imports=tests/parsing/subsettrans/comparison/imports.sh
bash -n "$launcher"
bash -n "$imports"

mktemp() { return 77; }
cp() { return 77; }
export -f mktemp cp
expect() {
  local expected=$1 status=0
  shift
  bash -O nocasematch "$@" || status=$?
  if [[ $status != "$expected" ]]; then
    printf 'Expected %s, got %s for' "$expected" "$status" >&2
    printf ' %q' "$@" >&2
    echo >&2
    exit 1
  fi
}

expect 77 "$launcher"
expect 77 "$imports" work --source-140 --values
expect 77 "$imports" work --pilot-148
expect 77 "$imports" work --imports
for mode in nat-add coordinates pc-length pc-get pc-get-last-index pc-concat; do
  expect 77 "$launcher" "--pilot-$mode"
  expect 77 "$imports" work "--pilot-$mode"
  expect 2 "$launcher" "--pilot-$mode" extra
  expect 2 "$imports" work "--pilot-$mode" extra
done

for mode in '' --unknown --pilot-unknown --pilot-pc-get-last --pilot-PC-GET \
            '--pilot-*' --pilot-unknown-160 --cuts-150 --imports-132; do
  expect 2 "$launcher" "$mode"
  expect 2 "$imports" work "$mode"
done
expect 2 "$launcher" --source-140 --values
expect 2 "$imports"
expect 2 "$imports" work
expect 2 "$imports" '' --imports
expect 2 "$imports" work --source-143
expect 2 "$imports" work --pilot-state-161
expect 2 "$imports" work --proofs-140 --values
expect 2 "$imports" work --source-140 ''
expect 2 "$imports" work --source-140 --values extra
