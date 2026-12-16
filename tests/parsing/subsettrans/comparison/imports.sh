#!/usr/bin/env bash
# Called by proof-checks.sh in the fresh comparison build.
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
RS
if [[ $2 = --proofs-140 ]]; then
  # Check the exact sequence whose IDs we report. The policy facade
  # rebuilds it separately and returns only registration identities.
  cat >> "$W/probe/imported.rs" <<'RS'
    let (schema, basis) = mizar_kernel::checker::check_definitions(&sequence)?;
    println!("kernel {schema} {basis:?}");
RS
fi
cat >> "$W/probe/imported.rs" <<'RS'
    let policy = mizar_proof::policy::VerifierPolicy::release();
    let views = mizar_proof::status::check_imported_registration_views(&graph, snapshot, &policy)?;
    println!("registration views {}", views.len());
    // These are the collector's candidates and citations, never proof receipts.
    let indexed = std::env::args().nth(2).as_deref() == Some("indexed");
    for (i, item) in sequence.items().iter().enumerate() {
        if indexed {
            print!("{i} ");
        }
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
root=$PWD
format=

# Compare the entire transcript, including partial progress before a refusal.
cd "$W/unit"
probe() {
  local id=$1 bin=$2 module=$3 expected=$4 rc=0
  shift 4
  "$W/target/debug/$bin" "$module" "$format" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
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

if [[ $2 = --proofs-140 ]]; then
  format=indexed
  # Use the original paths, imports and full dependencies. Restore each
  # file before testing another entry. Save every client under its case ID.
  linked() {
    local id=$1 module=$2 edit=$3
    local path="${module//.//}.miz"
    shift 3
    if [[ $edit = full ]]; then
      cp "$root/$path" "$W/$id"
    else
      sed '/^open theorem /,$d' "$root/$path" | sed "$edit" > "$W/$id"
    fi
    cp "$W/$id" "src/$path"
    probe "$id" imported "$module" "$@"
    cp "$root/$path" "src/$path"
  }
  unproved() {
    linked "$1" "$2" "$3" kernel.theorem.unproved "loaded $2" "collected $4"
  }
  S=formal.source.examples
  F=formal.foundation.examples
  L=formal.foundation.collection_lemmas
  linked sprefix "$S" '' success 4e4bece3211c1b5c7841aee9b98e7401b90dfbe5af70dd695e306f72b7f9a653
  unproved snatural "$S" 's/st not /st /' 194
  unproved swrong "$S" 's/by SrcSliceDef;/by SrcUnitDef;/' 194
  linked smissing "$S" 's/by SrcSliceDef;/by MissingDef;/' checker.definition.citation "loaded $S"
  linked fprefix "$F" '' success c69bd026af73e0983ea82fb4ff62ee352aa4182ff7ae6cd417cbd4583314447e
  unproved fpositive "$F" 's/  not (lib_replace/  (lib_replace/' 109
  unproved fnozero "$F" 's/LibReplaceDef, FolZeroDef/LibReplaceDef/' 109
  unproved fnoreplace "$F" 's/LibReplaceDef, FolZeroDef/FolZeroDef/' 109
  linked cprefix "$L" '' success 4575ff8c61643fe7d97d8309617fc87e48a5d25754075fadb0a98e80cc4bbdef
  unproved cbad "$L" 's/take fol_zero;/take R;/' 98
  unproved cany "$L" 's/ \& m = fol_zero//' 98
  for m in "$S" "$F" "$L"; do
    linked "full-$m" "$m" full subset.source.unsupported_or_inconsistent "loaded $m"
  done
  (cd "$W" && sha256sum -c - <<'HASHES'
bd03d9d5974d301e363ea37fd3a6546cf94859ebbf467f13afd7e51ccf59bdb0  sprefix
34fa314fa34de8d8b68393d1a9486bf2fa7140f13b9517c6e5794bf73611b576  fprefix
084de7995a55fb18358564954cf4fdd24d56d447721754b641a85c4d0823bf4c  cprefix
HASHES
  )
  exit 0
fi

cd "$root"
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

cd "$W/unit"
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

# Replay the first producer edge on the path to SrcSliceDef. Compare
# predicate and functor use in otherwise identical definition blocks.
probe integers imported formal.foundation.integers checker.definition.unknown 'loaded formal.foundation.integers'
sed -n '1,15p' src/formal/foundation/integers.miz > src/formal/foundation/add.miz
probe add imported formal.foundation.add checker.definition.unknown 'loaded formal.foundation.add'
cat > src/formal/foundation/use.miz <<'MIZ'
import ..fol.syntax;
definition
  let n be set;
  pred TestDef: test(n) means n = fol_zero;
end;
MIZ
probe number imported formal.foundation.use success c08ead6c71b0a63878c0131c0173c829ea3cac66af3253c52c9abd96c931d9ac
sed -i 's/n = fol_zero/fol_natural(n)/' src/formal/foundation/use.miz
probe guard imported formal.foundation.use checker.definition.unknown 'loaded formal.foundation.use'

# Hold the entire client fixed. Add the unused FolSignature structure
# to the same producer after fol_zero and compare with one local module.
cp src/zero.miz src/producer.miz
printf 'import .producer;\ntheorem Test: for x being set holds x = x;\n' > src/consumer.miz
probe plain imported consumer success 1cef172fec0d3180ebe47c998d4804845918e237906fc533fd773ce48dbe7676
sed -n '252,259p' src/formal/fol/syntax.miz >> src/producer.miz
probe record imported consumer subset.source.unsupported_or_inconsistent 'loaded consumer'
{ cat src/producer.miz; tail -n +2 src/consumer.miz; } > src/joined.miz
probe joined imported joined success ba005a5af8484ffe796ed927d3f7d804b28ccccffe030ce1e5fad8eb0910417c

# Move the entire prelude across the boundary. The target and its
# citation are the only item left in the consumer.
split_input target 1380 slices
probe target imported consumer checker.definition.citation 'loaded consumer'
