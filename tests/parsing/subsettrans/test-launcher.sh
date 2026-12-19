#!/usr/bin/env bash
# Run from the Formal root. Stop valid calls at the first setup command.
set -euo pipefail
launcher=tests/parsing/subsettrans/proof-checks.sh
imports=tests/parsing/subsettrans/comparison/imports.sh
bash -n "$launcher"
bash -n "$imports"
bash -n tests/parsing/subsettrans/comparison/application.sh

frozen=ee847da5223de616b3cf008236d0e5589ee7c085
original=e9c91ba79614befdf6c6377a54612ccd5848b903
mktemp() { echo "$V $route $parsing" >&2; return 77; }
cp() { echo "$suite" >&2; return 77; }
export -f mktemp cp
expect() {
  local expected=$1 status=0
  shift
  dispatch=$(bash -O nocasematch "$@" 2>&1) || status=$?
  if [[ $status != "$expected" ]]; then
    printf 'Expected %s, got %s for' "$expected" "$status" >&2
    printf ' %q' "$@" >&2
    echo >&2
    exit 1
  fi
}

expect 77 "$launcher"
[[ $dispatch = "63555d9fd9a39f7dda52fc7112894867665a5e64 legacy $frozen" ]]
expect 77 "$launcher" --before-146
[[ $dispatch = "dbb696ebc70e5e6a476bfe498b7f4bf9d1825029 legacy $frozen" ]]
expect 77 "$imports" work --source-140 --values
expect 77 "$imports" work --pilot-148
expect 77 "$imports" work --imports
for mode in nat-add coordinates pc-length pc-get pc-get-last-index pc-concat \
            individual-lemmas pc-get-last-index-at-length original 115 functors; do
  revision=555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4
  expected_suite=$mode.sh
  expected_parsing=$frozen
  case "$mode" in
    original|115|functors)
      revision=53d49bb51143d03f3f692177904b2c00d81f3b2e
      expected_parsing=$original
      expected_suite=$mode
      if [[ $mode = 115 ]]; then expected_suite=application.sh; fi
      if [[ $mode = functors ]]; then expected_parsing=worktree; fi
      ;;
    individual-lemmas|pc-get-last-index-at-length) revision=cfa83548dc72d28801ecbad4877794fb18fc4a76 ;;
    nat-add) expected_suite=application.sh ;;
    pc-get) expected_suite=pc-get ;;
  esac
  expect 77 "$launcher" "--pilot-$mode"
  [[ $dispatch = "$revision imports $expected_parsing" ]]
  expect 77 "$imports" work "--pilot-$mode"
  [[ $dispatch = "$expected_suite" ]]
  expect 2 "$launcher" "--pilot-$mode" extra
  expect 2 "$imports" work "--pilot-$mode" extra
done

for mode in '' --unknown --pilot-unknown --pilot-pc-get-last --pilot-PC-GET \
            --pilot-individual-lemma --pilot-Individual-lemmas --pilot-pc-get-last-index-at \
            '--pilot-*' --pilot-unknown-160 --cuts-150 --imports-132 --pilot-Original --pilot-origina \
            --pilot-11 --pilot-115x --Pilot-115 --pilot-Functors --pilot-functor; do
  expect 2 "$launcher" "$mode"
  expect 2 "$imports" work "$mode"
done
expect 2 "$launcher" --source-140 --values
expect 2 "$imports"
expect 2 "$imports" work
expect 2 "$imports" '' --imports
expect 2 "$imports" work --source-143
expect 2 "$imports" '' --pilot-original
expect 2 "$imports" '' --pilot-115
expect 2 "$imports" '' --pilot-functors
expect 2 "$imports" work --pilot-state-161
expect 2 "$imports" work --proofs-140 --values
expect 2 "$imports" work --source-140 ''
expect 2 "$imports" work --source-140 --values extra
