#!/usr/bin/env bash
# #25, ASSURE-03/v1. Run from the repository root with cargo-mizar
# from aabaa/mizar-evo 09c54809c52571c1300f9ac5ce12dcfe92014306 on PATH.
# Only the three complete linked modules below enter this scratch package.
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export CARGO_TARGET_DIR="$work/target"
mkdir -p "$work"/src/{checker,fol}
cp formal/fol/{syntax,rup}.miz "$work/src/fol/"
source_file=checker/rup_link.miz
entry="$work/src/$source_file"
cp "$source_file" "$entry"
touch "$work/src/lib.rs"
cat > "$work/Cargo.toml" <<'TOML'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
TOML
(cd "$work" && cargo generate-lockfile --offline && cargo mizar verify --locked --offline)
echo 'verified checker.rup_link'

# Each mutation starts from the original source. A parse error, an
# unrelated failure or a mutation that did nothing must fail this test.
reject() {
  local name=$1 edit=$2 rc=0
  sed "$edit" "$source_file" > "$entry"
  if cmp -s "$source_file" "$entry"; then echo "missing mutation $name" >&2; exit 1; fi
  (cd "$work" && cargo mizar verify --locked --offline) > "$work/output" 2>&1 || rc=$?
  if [[ $rc != 1 ]] || ! grep -Fxq 'cargo mizar: formal: checker.rup_link: kernel.theorem.unproved' "$work/output"; then
    cat "$work/output" >&2
    exit 1
  fi
  echo "rejected $name"
}

reject wrong_hint 's/\& e = rup_add(id, C, H, U)) or/\& e = rup_add(id, C, C, U)) or/'
reject different_delete 's/\& e = rup_delete(D));/\& e = rup_delete(fol_zero));/'
reject missing_match '/^theorem EcRecordsStep:/,$s/fol_value(F, i, e) \& ec_record_matches(r, e)/fol_value(F, i, e)/'
