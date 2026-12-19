#!/usr/bin/env bash
# #38 author capability checks only. Reuse LIB-01/#60 launchers unchanged.
# No proof audit, AST adapter, semantic implementation or upstream mutation.
set -euo pipefail
MODE=${1:---baseline}
[[ $# -le 1 && ( $MODE = --baseline || $MODE = --template-z1 ) ]]
PIN=22d63fd0673b9b00e589ef4c363f67ca350277ec
UPSTREAM=${UPSTREAM:-/home/nakasho/orchestration/mizar-formal/upstream-pinned}
[[ $(git -C "$UPSTREAM" rev-parse HEAD) = "$PIN" ]]
[[ -z $(git -C "$UPSTREAM" status --porcelain=v1) ]]
ROOT=$PWD
P=tests/capabilities/lib02
W=$(mktemp -d /tmp/lib02.XXXXXXXX)
echo "$W"
mkdir -p "$W"/{probe,input/src}
printf 'step\tstart\tend\texit\n' > "$W/steps.tsv"
{
  date --iso-8601=seconds
  hostname
  git rev-parse HEAD
  git -C "$UPSTREAM" rev-parse 'HEAD^{tree}'
  rustc --version
  cargo --version
  sha256sum tests/capabilities/parse.rs tests/parsing/subsettrans/types.rs "$P"/*.miz
} > "$W/identity.txt"
if [[ $MODE = --template-z1 ]]; then
  # Only the three missing conditions; template.miz uses saved evidence.
  cp "$P/z1/"*.miz "$W/input/src/"
else
  cp "$P"/*.miz "$W/input/src/"
  cp tests/capabilities/{identity,invalid_return,predicate_prefix,invalid_predicate_call}.miz "$W/input/src/"
  sed 's/object/set/g' tests/capabilities/identity.miz > "$W/input/src/setid.miz"
  sed 's/field origin/field support/' "$P/row.miz" > "$W/input/src/duplicate.miz"
  # Diagnostic deletion variant only, not an endorsed schema implementation.
  sed 's/Lib02Schema\[T,P\]/Lib02Schema/' "$P/scheme.miz" > "$W/input/src/unbracketed.miz"
fi
sha256sum "$W/input/src/"*.miz > "$W/inputs.sha256"

python3 - "$ROOT" "$UPSTREAM" "$W/probe" <<'PY'
from pathlib import Path
import sys
root, upstream, probe = map(Path, sys.argv[1:])
deps = '\n'.join(f'mizar-{n} = {{ path = "{upstream}/crates/mizar-{n}" }}'
                 for n in ('frontend', 'lexer', 'session', 'resolve', 'checker', 'core'))
(probe / 'Cargo.toml').write_text(f'''[package]
name = "lib02-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "syntax"
path = "{root}/tests/capabilities/parse.rs"
[[bin]]
name = "types"
path = "{root}/tests/parsing/subsettrans/types.rs"
[dependencies]
{deps}
''')
(probe / 'Cargo.lock').write_bytes((upstream / 'Cargo.lock').read_bytes())
PY
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_TARGET_DIR="$W/target"
# Same stream/status capture and refusal assertions as the previous unit.
run_case() {
  local name=$1 expected=$2 pattern=$3 rc=0 start end
  shift 3
  start=$(date --iso-8601=ns)
  "$@" > "$W/$name.out" 2> "$W/$name.err" || rc=$?
  end=$(date --iso-8601=ns)
  printf '%s\t%s\t%s\t%s\n' "$name" "$start" "$end" "$rc" >> "$W/steps.tsv"
  echo "$rc" > "$W/$name.status"
  echo "$name ($rc)"
  [[ $rc = "$expected" ]]
  grep -Fq "$pattern" "$W/$name.out" "$W/$name.err"
}
run_case build 0 Finished cargo build --offline --manifest-path "$W/probe/Cargo.toml"
run_case locked 0 Finished cargo build --offline --locked --manifest-path "$W/probe/Cargo.toml"
python3 - "$UPSTREAM/Cargo.lock" "$W/probe/Cargo.lock" <<'PY'
import sys, tomllib
from pathlib import Path
def packages(path):
    return {(p['name'], p['version'], p.get('source'), p.get('checksum'))
            for p in tomllib.loads(Path(path).read_text())['package']}
assert packages(sys.argv[2]) - packages(sys.argv[1]) == {('lib02-probe', '0.0.0', None, None)}
print('dependency identities: unchanged; only lib02-probe added')
PY
B="$W/target/debug"
if [[ $MODE = --template-z1 ]]; then
  run_case syntax 0 'syntax=rejected' "$B/syntax" "$W/input" \
    reject template_no_brackets_t.miz clean template_brackets_set.miz \
    clean template_no_brackets_set.miz
  cd "$W/input"
  run_case template_no_brackets_t 1 'unclean syntax' "$B/types" template_no_brackets_t.miz
  run_case template_brackets_set 1 algorithms.unsupported_source_types "$B/types" template_brackets_set.miz
  run_case template_no_brackets_set 1 algorithms.unsupported_source_types "$B/types" template_no_brackets_set.miz
else
  run_case syntax 0 'syntax=rejected' "$B/syntax" "$W/input" \
    clean row.miz clean duplicate.miz clean identity.miz clean setid.miz \
    clean unbracketed.miz clean predicate_prefix.miz \
    reject template.miz reject scheme.miz reject invalid_return.miz reject invalid_predicate_call.miz
  for expected in \
    'row.miz: ast=true diagnostics=0 recovered=0 syntax=clean' \
    'template.miz: ast=true diagnostics=3 recovered=2 syntax=rejected' \
    'scheme.miz: ast=true diagnostics=3 recovered=2 syntax=rejected' \
    'invalid_return.miz: ast=true diagnostics=1 recovered=0 syntax=rejected'; do
    grep -Fxq "$expected" "$W/syntax.out"
  done
  cd "$W/input"
  run_case object 0 'core diagnostics=0 seeds=0' "$B/types" identity.miz
  run_case set 1 algorithms.unsupported_source_types "$B/types" setid.miz
  run_case row 1 algorithms.unsupported_source_types "$B/types" row.miz
  run_case duplicate 1 'DuplicateDeclaration support' "$B/types" duplicate.miz
  run_case template 1 'unclean syntax' "$B/types" template.miz
  run_case scheme 1 'unclean syntax' "$B/types" scheme.miz
  run_case unbracketed 0 'collected Algorithms: []' "$B/types" unbracketed.miz
  run_case invalid 1 'unclean syntax' "$B/types" invalid_return.miz
fi
[[ $(git -C "$UPSTREAM" rev-parse HEAD) = "$PIN" ]]
[[ -z $(git -C "$UPSTREAM" status --porcelain=v1) ]]
if [[ $MODE = --template-z1 ]]; then
  echo 'LIB-02 Z1 addition: 3 syntax and 3 local intake/type observations; original evidence reused.'
else
  echo 'LIB-02: 10 syntax observations and 8 local intake/type observations; no codec or proof acceptance.'
fi
