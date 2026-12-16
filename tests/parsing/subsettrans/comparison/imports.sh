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
if [[ $2 = --proofs-140 || $2 = --source-140 || $2 = --pilot-142 ]]; then
  # Check the exact sequence whose IDs we report. The policy facade
  # rebuilds it separately and returns only registration identities.
  cat >> "$W/probe/imported.rs" <<'RS'
    let (schema, basis) = mizar_kernel::checker::check_definitions(&sequence)?;
    println!("kernel {schema} {basis:?}");
    // A block has no top-level citations. Bind its witnesses, scoped
    // references and definition indices to the checked sequence too.
    for i in 0..sequence.items().len() {
        if let Some(steps) = sequence.proof(i) {
            println!("steps {i} {steps:?}");
        }
    }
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
if [[ $2 != --pilot-142 ]]; then cp -r formal "$D/"; fi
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

if [[ $2 = --pilot-142 ]]; then
  format=indexed
  # As in probe.sh, formal is the package name. Relative test modules
  # keep their authored paths. Only the actual dependencies enter src/.
  cd "$root"
  cp --parents "$P"/{singleton,calls}.miz "$D/"
  (cd formal && cp --parents fol/syntax.miz foundation/{integers,collections,collection_lemmas,data}.miz \
    source/{syntax,parsing}.miz "$D/")
  cd "$W/unit"
  mod=tests.parsing.subsettrans
  entry="src/$P/singleton.miz"
  cp "$entry" "$W/full"
  head -n 23 "$entry" > "$W/prefix"
  cli() {
    local id=$1 command rc out
    for command in check build; do
      rc=0
      out="$W/$id-$command"
      "$W/target/debug/cargo-mizar" mizar "$command" --offline --locked > "$out.out" 2> "$out.err" || rc=$?
      echo "$rc" > "$out.status"
      [[ $rc = 1 && ! -s $out.out ]]
      echo 'cargo mizar: formal: expected one Mizar source' | cmp - "$out.err"
    done
  }
  for id in full prefix; do
    cp "$W/$id" "$entry"
    cli "$id"
    if [[ $id = full ]]; then
      probe full-calls refs "$mod.calls" 'load: declaration.unsupported-interface'
      probe full-load refs "$mod.singleton" 'load: declaration.unsupported-interface'
    else
      probe prefix-calls refs "$mod.calls" 'references: name.unresolved: pc_concat'
      probe prefix-load refs "$mod.singleton" 'references: name.unresolved: src_seq1'
    fi
  done
  cp "$W/full" "$entry"
  (cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check,laws}.miz "$D/")
  cli pair
  probe whole refs "$mod.whole" 'references: name.unresolved: pilot_start'
  probe terms refs "$mod.terms" 'references: name.unresolved: pilot_child'
  probe reference refs "$mod.reference" 'references: name.unresolved: fol_atom'
  probe checker refs "$mod.check" 'references: name.unresolved: src_seq3'

  # Distinguish declaration publication from a use of an imported functor.
  echo 'open lemma Test: for i being set holds i = i;' > "$W/lemma"
  sed 's/open lemma/open theorem/' "$W/lemma" > "$W/theorem"
  cp "$W/lemma" src/kind.miz
  probe lemma refs kind 'load: declaration.unsupported-interface'
  cp "$W/theorem" src/kind.miz
  probe theorem refs kind success 632503b06cd7468ba3062ff4b19b7d2fc328ebc3ff38e459ef26142234a416fb
  echo 'definition let x be set; func IdDef: my_id(x) -> set equals x; end;' > src/identity.miz
  printf 'import .identity;\ndefinition let a be set; algorithm use_identity(a) -> set ensures result = a do return my_id(a); end; end;\n' > src/call.miz
  sed 's/return my_id(a)/return a/' src/call.miz > src/unused.miz
  probe call refs call 'references: name.unresolved: my_id'
  probe unused refs unused success dad2259200f9364a45c708b08c83e3850398304421748dc434dcf06f3e0de95b

  probe parsing imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 235'
  head -n 12 src/source/parsing.miz > src/source/firstop.miz
  probe firstop imported source.firstop kernel.definition.existence 'loaded source.firstop' 'collected 191'

  # Complete files, no open items or truncation. Keep both transcripts.
  path="src/$P/laws.miz"
  for id in laws old inside reversed; do
    case "$id" in
      laws) edit='' ;;
      old) edit='s/fol_pair(n, fol_zero) in R/fol_pair(n, fol_zero) in S/' ;;
      inside) edit='s/not i in n/i in n/' ;;
      reversed) edit='s/x in A implies x in B)))/x in B implies x in A)))/' ;;
    esac
    sed "$edit" "$root/$P/laws.miz" > "$W/$id"
    cp "$W/$id" "$path"
    sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections}.miz "$path" > "$W/local-$id"
    cp "$W/local-$id" src/sample.miz
    if [[ $id = laws ]]; then
      probe laws imported "$mod.laws" success 6a788e350866de4f6d627e57ff763883eaba26f3b055c98e4e4050cab5385f73
      probe local-laws direct sample success 934793fb90c0711a7af63b17498f74d4a5112d6d38bee97b01425035015e1189
    else
      probe "$id" imported "$mod.laws" kernel.theorem.unproved "loaded $mod.laws" 'collected 94'
      probe "local-$id" direct sample kernel.theorem.unproved 'collected 94'
    fi
  done
  exit 0
fi

if [[ $2 = --proofs-140 || $2 = --source-140 ]]; then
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
  linked sprefix "$S" '' success 81309f08b6da8220d20a83307621a3247367ef2f057c47dd12211d7c759b1459
  unproved snatural "$S" 's/st not /st /' 196
  unproved swrong "$S" 's/^  by SrcSliceDef;/  by SrcUnitDef;/' 196
  linked smissing "$S" 's/^  by SrcSliceDef;/  by MissingDef;/' checker.definition.citation "loaded $S"
  # Change the input in both the goal and the local projection.
  unproved seof "$S" '/^theorem SrcReversedSliceInvalid:/,/^end;/ {
    s/fol_one, fol_one, fol_zero, fol_zero)/fol_one, fol_one, fol_one, fol_zero)/
    s/fol_one in fol_zero or fol_one = fol_zero/fol_one in fol_one or fol_one = fol_one/
  }' 196
  unproved splain "$S" '/^theorem SrcExtraDetailInvalid:/,/^end;/ {
    s/src_seq1(fol_zero), fol_zero, fol_one)/src_seq1(fol_zero), fol_zero, fol_zero)/
    s/implies fol_one = fol_zero)/implies fol_zero = fol_zero)/
  }' 196
  unproved sempty "$S" '/^theorem SrcExtraDetailInvalid:/,$s/take {fol_zero};/take {};/' 196
  unproved snoone "$S" '/^theorem SrcReversedSliceInvalid:/,/^end;/s/ by FolOneDef;/;/' 196
  unproved snozero "$S" 's/by Detail, IfEqual, FolZeroDef;/by Detail, IfEqual;/' 196
  unproved snoorder "$S" 's/thus thesis by SrcSliceDef;/thus thesis;/' 196
  unproved snodetail "$S" 's/thus thesis by SrcCoreShapeDef;/thus thesis;/' 196
  linked sbadlabel "$S" 's/by SrcCoreShapeDef;/by MissingDef;/' checker.definition.citation "loaded $S"

  # Same clients and controls, now as a single module with local IDs.
  # Do not count this second check as an additional closed declaration.
  cat src/formal/fol/syntax.miz > "$W/prelude"
  sed '/^import /d' src/formal/foundation/{integers,collections,data}.miz \
    src/formal/source/syntax.miz >> "$W/prelude"
  for id in sprefix seof splain sempty snoone snozero snoorder snodetail sbadlabel; do
    { cat "$W/prelude"; sed '/^import /d' "$W/$id"; } > "$W/local-$id"
    cp "$W/local-$id" src/sample.miz
    case $id in
      sprefix) probe local-sprefix direct sample success e9e964d79dfe42a0082f5c2b048c9fcce95e53edbf54ec47b2d08ce58e3122e8 ;;
      sbadlabel) probe local-sbadlabel direct sample checker.definition.citation ;;
      *) probe "local-$id" direct sample kernel.theorem.unproved 'collected 196' ;;
    esac
  done
  linked fprefix "$F" '' success c69bd026af73e0983ea82fb4ff62ee352aa4182ff7ae6cd417cbd4583314447e
  unproved fpositive "$F" 's/  not (lib_replace/  (lib_replace/' 109
  unproved fnozero "$F" 's/LibReplaceDef, FolZeroDef/LibReplaceDef/' 109
  unproved fnoreplace "$F" 's/LibReplaceDef, FolZeroDef/FolZeroDef/' 109
  linked cprefix "$L" '' success b11037e8a6fba4ceede24fae857c8d46e620cc9d21d34b9ef36ff7c5406832bd
  unproved cbad "$L" 's/take fol_zero;/take R;/' 98
  unproved cany "$L" 's/ \& m = fol_zero//' 98
  # Check two complete dependencies as entries, including their last
  # item. Both have no open declarations, so the edits use the whole file.
  linked syntax formal.source.syntax full success 27981b347d6cfc2b6815079f0d4e20f89c5cb4f539060c0ee5e33ce9bfa59865
  unproved wrongdomain formal.source.syntax '/^theorem SrcTokenSource:/,$s/fol_graph(S, n)/fol_graph(T, n)/' 190
  linked rup formal.fol.rup full success b15104da9133695091fcda3d516981de6928591bcc1530a856527b81b958a523
  linked unboundvaluation formal.fol.rup '/^  pred RupSatisfiableDef:/,$s/rup_models(V, M, g)/rup_models(V, M, missing)/' \
    checker.definition.unknown 'loaded formal.fol.rup'
  for m in "$S" "$F" "$L" formal.fol.semantics formal.fol.encoding formal.fol.encoding_lemmas; do
    linked "full-$m" "$m" full subset.source.unsupported_or_inconsistent "loaded $m"
  done
  (cd "$W" && sha256sum -c - <<'HASHES'
f54eb6bcabdd2d4da5e25c23dd05fbc1212110eb15aa090ac52f15d0ae38d304  sprefix
fdc67695705306ee4f846a7e4f6da232a499448036b58801d3d15cf14a3d9d89  syntax
9e881dcd8c1d4289adc65505e1327063aae1f53859a9f6710bc700614baeabd8  rup
e93aa96d5e9a0b8fb78e44515b38635b5638e36ab88588997132ff67a6d0a2a0  local-sprefix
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
