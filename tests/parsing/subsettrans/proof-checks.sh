#!/usr/bin/env bash
# #60 only. Run from the Formal root with UPSTREAM pointing to mizar-evo.
# Check local source with the processor. Keep each input, stream and status.
set -euo pipefail
P=tests/parsing/subsettrans
V=f4c1cf0f24d0add3400f7573e31a7bb6ea044f10
W=$(mktemp -d)
echo "$W"
mkdir -p "$W"/{processor,probe,unit/src}
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0 CARGO_TARGET_DIR="$W/target"
# Reuse the package, snapshot and loader from the import probe. Only the
# scratch caller changes. Neither the processor nor Formal gains a runtime.
sed '/use mizar_checker/d; /let refs = check_module_references/,$d' "$P/imports.rs" > "$W/probe/local.rs"
cat >> "$W/probe/local.rs" <<'RS'
    let (source, symbols) = graph.source(&entry).ok_or("no entry")?;
    let sequence = mizar_checker::source_sequent::check_source_definitions(source, symbols)?;
    println!("collected {}", sequence.items().len());
    let policy = mizar_proof::policy::VerifierPolicy::development();
    let result = mizar_proof::status::check_source_definitions(source, symbols, &policy)?;
    println!("checked {}", result.len());
    for s in result { println!("{}", s.local().as_str()); }
    Ok(())
}
RS
cat > "$W/probe/Cargo.toml" <<'TOML'
[package]
name = "proof-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "local"
path = "local.rs"
[dependencies]
TOML
for dep in build checker proof resolve session; do
  echo "mizar-$dep = { path = \"../processor/crates/mizar-$dep\" }" >> "$W/probe/Cargo.toml"
done
cp "$W/processor/Cargo.lock" "$W/probe/"
(cd "$W/probe"; cargo build --offline; cargo build --locked --offline)
cat > "$W/unit/Cargo.toml" <<'TOML'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
TOML
touch "$W/unit/src/lib.rs"
(cd "$W/unit"; cargo generate-lockfile --offline)

# Concatenate existing definition blocks without their module imports.
F=formal/fol/syntax.miz
L=formal/foundation/collection_lemmas.miz
{
  sed -n '8,27p;172,244p' "$F"
  sed -n '6,15p' formal/foundation/integers.miz
  sed -n '6,13p;38,66p;87,99p' formal/foundation/collections.miz
  sed -n '263,273p' formal/source/syntax.miz
} > "$W/ops"
(cd "$W" && echo '72b3cda7ed98289aa0e707d1458c30956f6ba907685799e3dd568a14cf12207f  ops' | sha256sum -c -)

# Keep the open body separate from direct proof attempts, including the
# comparison with Base's constructor under the original set guards.
sed -n '24,27p' "$F" > "$W/pair"
sed -n '27,37p' "$W/processor/tests/fixtures/x-data/foundation/src/relations.miz" > "$W/base"
{ cat "$W/pair"; sed -n '/^open theorem PlanPairInjective:/,/^end;/p' "$L"; } > "$W/body"
sed -n '/^open theorem PlanPairInjective:/,+1p' "$L" | sed 's/^open //;s/b = d$/b = d by FolPairDef;/' > "$W/law"
cat "$W/pair" "$W/law" > "$W/direct"
{ cat "$W/base"; sed 's/fol_pair/ordered_pair/g;s/by FolPairDef;/by OrderedPairDef, UnorderedPairDef;/' "$W/law"; } > "$W/ordered"
sed 's/, UnorderedPairDef;$/;/' "$W/ordered" > "$W/uncited"
sed 's/a = c \& b = d/a = d \& b = c/' "$W/ordered" > "$W/swapped"
cat "$W/base" "$W/pair" > "$W/bridge"
echo 'theorem PairAgreement: for x,y being set holds fol_pair(x,y) = ordered_pair(x,y) by FolPairDef, OrderedPairDef, UnorderedPairDef;' >> "$W/bridge"
{ cat "$W/ops"; sed -n '169,176p' formal/source/parsing.miz; } > "$W/read"

# Isolate single steps from the append, lookup and indexing arguments.
while read -r file text; do
  { cat "$W/ops"; echo "$text"; } > "$W/$file"
done <<'CASES'
absent theorem Absent: for R, A, k being set st lib_map(R, A) & not k in A holds lib_lookup(R, A, k, lib_none) by LibLookupDef;
missing theorem Missing: for R, A, k, r, s being set st lib_lookup(R, A, k, r) & lib_lookup(R, A, k, s) & not k in A holds r = lib_none & s = lib_none by LibLookupDef;
outside theorem Outside: for R, n, i, r being set st fol_sequence(R, n) & fol_natural(i) & not i in n holds (lib_at(R, n, i, r) iff r = lib_none) by LibAtDef;
slot theorem Row: for S, n, x, T being set st lib_append(S, n, x, T) holds fol_value(T, n, x) by LibAppendDef;
present theorem Present: for R, A, k, x being set st lib_map(R, A) & k in A & fol_value(R, k, x) holds lib_lookup(R, A, k, lib_some(x)) by LibLookupDef;
CASES
sed 's/ \& not k in A holds/ holds/' "$W/absent" > "$W/anykey"
sed 's/ \& fol_natural(i) \& not i in n holds/ \& not i in n holds/' "$W/outside" > "$W/nonatural"
sed 's/ \& not i in n holds/ holds/' "$W/outside" > "$W/anyindex"
sed 's/holds fol_value(T, n, x)/holds fol_value(S, n, x)/' "$W/slot" > "$W/old"
sed 's/ by LibAppendDef;/;/' "$W/slot" > "$W/noappend"

cd "$W/unit"
check_case() {
  local c=$1 count=$2 error=${3:-} rc=0
  cp "$W/$c" src/sample.miz
  "$W/target/debug/local" sample > "$W/$c.out" 2> "$W/$c.err" || rc=$?
  echo "$rc" > "$W/$c.status"
  echo "$c ($rc)"
  head -2 "$W/$c.out"
  cat "$W/$c.err"
  if [[ $count != 0 ]]; then grep -Fxq "collected $count" "$W/$c.out"; fi
  if [[ -z $error ]]; then
    [[ $rc = 0 ]]
    grep -Fxq "checked $count" "$W/$c.out"
  else
    [[ $rc = 1 ]]
    grep -Fxq "Error: \"$error\"" "$W/$c.err"
  fi
}

check_case ops 24
for c in slot absent missing outside; do check_case "$c" 25; done
# Present is a valid obligation still unproved, not a negative example.
for c in present anykey nonatural anyindex old noappend; do
  check_case "$c" 25 kernel.theorem.unproved
done
check_case read 25 kernel.definition.existence
check_case pair 1
check_case body 0 subset.source.unsupported_or_inconsistent
check_case direct 2 kernel.theorem.unproved
check_case ordered 3
check_case uncited 3 kernel.theorem.unproved
check_case swapped 3 kernel.theorem.unproved
check_case bridge 4 kernel.theorem.unproved
