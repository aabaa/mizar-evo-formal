#!/usr/bin/env bash
# Called by proof-checks.sh in the fresh #130 or #131 build.
set -euo pipefail
shopt -u nocasematch
W=$1
P=tests/parsing/subsettrans
D="$W/unit/src"
cp "$P/imports.rs" "$W/probe/refs.rs"
sed '/use mizar_checker/d; /let refs = check_module_references/,$d' "$P/imports.rs" > "$W/probe/imported.rs"
cat >> "$W/probe/imported.rs" <<'RS'
    println!("loaded {name}");
    let sequence = mizar_checker::source_sequent::check_imported_definitions(&graph)?;
    println!("collected {}", sequence.items().len());
    let policy = mizar_proof::policy::VerifierPolicy::release();
    let views = mizar_proof::status::check_imported_registration_views(&graph, snapshot, &policy)?;
    println!("registration views {}", views.len());
    // These are the collector's candidates and citations, never proof receipts.
    for item in sequence.items() {
        println!("{} {} {:?}", item.symbol.module().path().as_str(),
                 item.symbol.local().as_str(), item.citations);
    }
    Ok(())
}
RS
for bin in refs imported; do
  printf '[[bin]]\nname="%s"\npath="%s.rs"\n' "$bin" "$bin" >> "$W/probe/Cargo.toml"
done
(cd "$W/probe" && cargo build --locked --offline --bin imported --bin refs)

# Keep the complete authored modules. The short client removes only
# unrelated fixtures and open claims after the target.
cp -r formal "$D/"
sed '/^definition$/,$d' formal/source/examples.miz > "$D/formal/source/solo.miz"
sed 's/ as FolSyntax//' "$D/formal/source/solo.miz" > "$D/formal/source/duplicate.miz"
sed -n '8,10p' formal/fol/syntax.miz > "$D/zero.miz"
{ echo 'import .zero;'; sed -n '12,14p' formal/fol/syntax.miz; } > "$D/one.miz"
printf 'import .one;\ntheorem Test: for x being set holds x = x;\n' > "$D/two.miz"
sed -n '179,183p' formal/fol/syntax.miz > "$D/sub.miz"
echo 'theorem Test: for A being set holds fol_subset(A,A) by FolSubsetDef;' > "$W/claim"
cat "$D/sub.miz" "$W/claim" > "$D/same.miz"
{ echo 'import .sub;'; cat "$W/claim"; } > "$D/used.miz"
sed 's/ by FolSubsetDef;$/;/' "$D/used.miz" > "$D/uncited.miz"

# Compare the entire transcript, including partial progress before a refusal.
cd "$W/unit"
probe() {
  local id=$1 bin=$2 module=$3 expected=$4 rc=0
  shift 4
  "$W/target/debug/$bin" "$module" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  if [[ $expected = success ]]; then
    [[ $rc = 0 && ! -s $W/$id.err ]]
    (cd "$W" && echo "$1  $id.out" | sha256sum -c -)
  else
    [[ $rc = 1 ]]
    printf 'Error: "%s"\n' "$expected" | cmp - "$W/$id.err"
    { for line; do echo "$line"; done; } | cmp - "$W/$id.out"
  fi
}

case "$2" in
  --imports)
    probe two imported two checker.definition.context 'loaded two'
    refusal=checker.definition.context
    ;;
  --imports-131)
    probe two imported two success e58913fa1415cc25d9633b70cbfdb0c75489f066cd351164260929417f460cb4
    sed 's/x = x/x = fol_one/' src/two.miz > src/wrong.miz
    probe wrong imported wrong kernel.theorem.unproved 'loaded wrong' 'collected 3'
    sed 's/x = x/x = fol_zero/' src/two.miz > src/hidden.miz
    probe hidden imported hidden checker.definition.unknown 'loaded hidden'
    refusal=checker.definition.unknown
    ;;
  *) exit 2 ;;
esac
for module in formal.source.examples formal.source.solo formal.source.syntax; do
  probe "$module" imported "$module" "$refusal" "loaded $module"
done
probe alias imported formal.source.duplicate 'load: path.DuplicateAlias'
probe references refs formal.source.solo 'references: name.unresolved: unsupported source occurrence'
probe localpred imported same success 3a4dccb1841170904549325a9ca8e4bab383ca1e4585d5e18377107efe18e100
probe importpred imported used checker.definition.citation 'loaded used'
probe nolabel imported uncited checker.definition.unknown 'loaded uncited'

# Diagnostic split only. Keep both sides of each cut and confirm that
# removing the scratch import reconstructs the exact single-module input.
split_input() {
  local id=$1 lines=$2 file=$3
  head -n "$lines" "$W/$file" > "$W/$id.producer"
  { echo 'import .producer;'; tail -n "+$((lines+1))" "$W/$file"; } > "$W/$id.consumer"
  { cat "$W/$id.producer"; tail -n +2 "$W/$id.consumer"; } | cmp - "$W/$file"
  cp "$W/$id.producer" src/producer.miz
  cp "$W/$id.consumer" src/consumer.miz
}
split_input functors 168 slices
probe functors imported consumer success 25186bd4c1a5af14ba2c55eb939781f217c35fccb5ed6faa5faced753b90e0dc
for id in natural nocite; do
  split_input "split-$id" 168 "$id"
  probe "split-$id" imported consumer kernel.theorem.unproved 'loaded consumer' 'collected 191'
done
split_input predicate 177 slices
probe predicate imported consumer checker.definition.unknown 'loaded consumer'
