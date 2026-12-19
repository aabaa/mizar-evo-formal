#!/usr/bin/env bash
# #39 author verification. All processor calls use the unchanged Formal pin.
set -euo pipefail
[[ $# = 0 ]]
PIN=22d63fd0673b9b00e589ef4c363f67ca350277ec
UPSTREAM=${UPSTREAM:-/home/nakasho/orchestration/mizar-formal/upstream-pinned}
[[ $(git -C "$UPSTREAM" rev-parse HEAD) = "$PIN" ]]
[[ -z $(git -C "$UPSTREAM" status --porcelain=v1) ]]
ROOT=$PWD
P=tests/capabilities/assure06
W=$(mktemp -d /tmp/assure06.XXXXXXXX)
echo "$W"
mkdir -p "$W"/{probe,input/src}
printf 'step\tstart\tend\texit\n' > "$W/steps.tsv"
{
  date --iso-8601=ns
  hostname
  git rev-parse HEAD
  git -C "$UPSTREAM" rev-parse 'HEAD^{tree}'
  rustc --version
  cargo --version
  sha256sum "$UPSTREAM/Cargo.lock" tests/capabilities/parse.rs \
    tests/parsing/subsettrans/types.rs "$P/theorem.rs" "$P/"*.miz
} > "$W/identity.txt"
cp -r formal "$W/input/src/"
cp "$P/"*.miz "$W/input/src/"
# Isolate the original pair definition, proof-local helpers and entire proof.
# No rewriting, new hypothesis, definition or theorem is introduced.
python3 - "$ROOT" "$W/input/src/pair.miz" <<'PY'
from pathlib import Path
import sys
root, output = map(Path, sys.argv[1:])
syntax = (root / 'formal/fol/syntax.miz').read_text()
lemmas = (root / 'formal/foundation/collection_lemmas.miz').read_text()
start = syntax.rindex('definition\n', 0, syntax.index('func FolPairDef:'))
end = syntax.index('end;', start) + len('end;\n')
helpers = lemmas.index('definition\n', lemmas.index(':: A proof-local presentation'))
stop = lemmas.index(':: Separate the rows whose first coordinates', helpers)
output.write_text(syntax[start:end] + '\n' + lemmas[helpers:stop])
PY
find "$W/input/src" -type f -name '*.miz' -print0 | sort -z | xargs -0 sha256sum > "$W/inputs.sha256"

# Reuse the previous unit's unmodified syntax and local collection/type launchers.
python3 - "$ROOT" "$UPSTREAM" "$W/probe" <<'PY'
from pathlib import Path
import sys
root, upstream, probe = map(Path, sys.argv[1:])
deps = '\n'.join(f'mizar-{n} = {{ path = "{upstream}/crates/mizar-{n}" }}'
                 for n in ('frontend', 'lexer', 'session', 'resolve', 'checker',
                           'core', 'proof', 'kernel', 'vc'))
(probe / 'Cargo.toml').write_text(f'''[package]
name = "assure06-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "syntax"
path = "{root}/tests/capabilities/parse.rs"
[[bin]]
name = "types"
path = "{root}/tests/parsing/subsettrans/types.rs"
[[bin]]
name = "theorem"
path = "{root}/tests/capabilities/assure06/theorem.rs"
[dependencies]
{deps}
''')
(probe / 'Cargo.lock').write_bytes((upstream / 'Cargo.lock').read_bytes())
PY
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
export CARGO_TARGET_DIR="$W/target"
run_case() {
  local name=$1 expected=$2 pattern=$3 rc=0 start end
  shift 3
  # Fresh directory plus exclusive creation prevents alias/overwrite success.
  [[ ! -e $W/$name.status && ! -e $W/$name.out && ! -e $W/$name.err ]]
  printf '%q ' "$@" > "$W/$name.command"
  printf '\n' >> "$W/$name.command"
  start=$(date --iso-8601=ns)
  (set -o noclobber; "$@" > "$W/$name.out" 2> "$W/$name.err") || rc=$?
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
assert packages(sys.argv[2]) - packages(sys.argv[1]) == {('assure06-probe', '0.0.0', None, None)}
print('dependency identities unchanged; only assure06-probe added')
PY
B="$W/target/debug"
run_case syntax 0 'syntax=rejected' "$B/syntax" "$W/input" \
  clean reflexive.miz clean false.miz clean pair.miz \
  clean reflexive_proof.miz clean false_proof.miz clean set_proof.miz clean set_false.miz \
  reject formal/fol/syntax.miz reject formal/foundation/collection_lemmas.miz \
  reject formal/fol/binding_lemmas.miz reject formal/fol/semantics_lemmas.miz \
  reject formal/source/proof_plan_lemmas.miz
cd "$W/input"
# Collection is intentionally measured for both true and false statements.
# Its successful empty Algorithm list is NEVER treated as a theorem proof.
run_case collect_true 0 'collected Algorithms: []' "$B/types" reflexive.miz
run_case collect_false 0 'collected Algorithms: []' "$B/types" false.miz
run_case theorem_true 1 'original-source theorem candidates unavailable' "$B/theorem" reflexive.miz
run_case theorem_false 1 'original-source theorem candidates unavailable' "$B/theorem" false.miz
run_case theorem_pair 1 'original-source theorem candidates unavailable' "$B/theorem" pair.miz
run_case proof_true 1 'unsupported source theorem formula payload' "$B/theorem" reflexive_proof.miz
run_case proof_false 1 'original-source theorem candidates unavailable' "$B/theorem" false_proof.miz
run_case proof_set 0 'kernel=Accepted policy=DischargedBuiltin' "$B/theorem" set_proof.miz
run_case proof_set_false 1 'original-source theorem candidates unavailable' "$B/theorem" set_false.miz
[[ $(git -C "$UPSTREAM" rev-parse HEAD) = "$PIN" ]]
[[ -z $(git -C "$UPSTREAM" status --porcelain=v1) ]]
echo 'ASSURE-06: capability observations only; no new project target proof credit.'
