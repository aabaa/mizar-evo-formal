#!/usr/bin/env bash
# #60 comparisons, plus the isolated #38 pin-only capability profile.
# Run from the Formal root with UPSTREAM pointing to mizar-evo.
# Check local and linked source. Scripts reconstruct scratch inputs and log probe results.
set -euo pipefail
shopt -u nocasematch
if [[ $# = 1 && $1 = --assure06-pin ]]; then
  exec bash tests/capabilities/assure06/check.sh
fi
if [[ $# = 1 && $1 = --lib02-pin ]]; then
  exec bash tests/capabilities/lib02/check.sh
fi
P=tests/parsing/subsettrans
# Comparison only. INIT-02/v1 remains at 22d63fd0.
V=63555d9fd9a39f7dda52fc7112894867665a5e64
# Select the early handoff together with the processor. The default and
# older comparisons continue below with their own local fixtures.
route=legacy
integrated=no
# Positional constructors use the frozen source unless a mode selects another input.
parsing=ee847da5223de616b3cf008236d0e5589ee7c085
if (( $# )); then
  [[ $# = 1 ]] || exit 2
  case "$1" in
    --pilot-original|--pilot-115|--pilot-functors)
      V=53d49bb51143d03f3f692177904b2c00d81f3b2e
      route=imports
      integrated=yes
      if [[ $1 = --pilot-functors ]]; then
        parsing=worktree
      else
        parsing=e9c91ba79614befdf6c6377a54612ccd5848b903
      fi
      ;;
    --before-146) V=dbb696ebc70e5e6a476bfe498b7f4bf9d1825029 ;;
    --after-146) V=fb024d60541ce2a05df1c086f65b3568c9264156 ;;
    --hit-158|--pilot-openrow-158|--pilot-offsets-158) V=6a41df21970ca98c7549e5c134069dd03f91e567; route=driver ;;
    --pilot-assertion-160|--pilot-transfer-160) V=5c68c4f1630e08b0b08ab0d1ddb53c30b79a3e97; route=imports ;;
    --pilot-state-161) V=3af16bcb1a99a5fed3f28bb3d42f574998504b82; route=state ;;
    --pilot-assignment) V=3d4e7fbf96e37901f706a7129a08789c91f7b883; route=driver ;;
    --pilot-binding|--pilot-groups|--pilot-classification) V=09c54809c52571c1300f9ac5ce12dcfe92014306; route=driver ;;
    --pilot-individual-lemmas|--pilot-pc-get-last-index-at-length)
      V=cfa83548dc72d28801ecbad4877794fb18fc4a76
      route=imports
      ;;
    --pilot-nat-add|--pilot-coordinates|--pilot-pc-length|\
    --pilot-pc-get|--pilot-pc-get-last-index|--pilot-pc-concat)
      V=555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4
      route=imports
      ;;
    --matches-157|--projections-157) V=9f9b38bd8c0107bef6d6e49e2d1592d290c6cd1c; route=driver ;;
    --loops-155) V=b724ff5ff1be454122e6193d00296d4bbe84a3ac; route=driver ;;
    --fields-154) V=b67a00b92663999a15f65fb713aa96cdb300ab8e; route=imports ;;
    --inputs-153) V=ba58aed1ff44629aced6eb8417f38b56e65bb909; route=imports ;;
    --cuts-149|--tables-149|--scan-149)
      V=89d537e82c50c182686f9863d20bdd937382aa26
      if [[ $1 != --cuts-149 ]]; then route=imports; fi
      ;;
    --pilot-148|--cuts-148)
      V=940592fbecdf64e32d0da1e902ffbf3db85f0ddf
      if [[ $1 = --pilot-148 ]]; then route=driver; fi
      ;;
    --pilot-142) V=b2822ce17258d2315341b6d0eb8f153459c94768; route=driver ;;
    --source-140|--proofs-140)
      V=829b6604f4c747c5a181864d03923f2c3645eada
      if [[ $1 = --source-140 ]]; then route=imports; fi
      ;;
    --source-143)
      V=ed81b37db0f9940f39bac594e9447489661e2da9
      route=imports
      # Run the entire #140 source suite plus the value cases on one
      # processor. Record the actual revision independently of suite names.
      set -- --source-140 --values
      ;;
    --local-135) V=7ab6fa40d09472b44a0d5cef45a61da711a5683a ;;
    --imports) V=4d4e483c3df3d13a1830545103b4cd5686995f00 ;;
    --imports-131) V=61f80a30e885199a9f50d280357ab89986067b95 ;;
    *) exit 2 ;;
  esac
fi
W=$(mktemp -d)
echo "$W"
echo "$V" > "$W/processor.rev"
mkdir -p "$W"/{processor,probe,unit/src}
if [[ $integrated = yes ]]; then
  [[ $(git -C "$UPSTREAM" rev-parse "$V^{tree}") = 9fcdbb89005f3d79fee5376e82c4e9dc618cc8da ]]
fi
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0 CARGO_TARGET_DIR="$W/target"
# Reuse the package, snapshot and loader from the import probe. Only the
# scratch caller changes. Neither the processor nor Formal gains a runtime.
sed '/use mizar_checker/d; /let refs = check_module_references/,$d' "$P/imports.rs" > "$W/probe/local.rs"
cat >> "$W/probe/local.rs" <<'RS'
    let (source, symbols) = graph.source(&entry).ok_or("no entry")?;
    let sequence = mizar_checker::source_sequent::check_source_definitions(source, symbols)?;
    println!("collected {}", sequence.items().len());
    let policy = mizar_proof::policy::VerifierPolicy::release();
    let result = mizar_proof::status::check_source_definitions(source, symbols, &policy)?;
    println!("checked {}", result.len());
    for s in result { println!("{}", s.local().as_str()); }
    Ok(())
}
RS
cp "$P/comparison/direct.rs" "$W/probe/"
cat > "$W/probe/Cargo.toml" <<'TOML'
[package]
name = "proof-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "local"
path = "local.rs"
[[bin]]
name = "direct"
path = "direct.rs"
[dependencies]
TOML
for dep in build checker frontend proof resolve session; do
  echo "mizar-$dep = { path = \"../processor/crates/mizar-$dep\" }" >> "$W/probe/Cargo.toml"
done
if [[ $route != legacy || ${1-} = --proofs-140 || ${1-} = --cuts-* ]]; then
  echo 'mizar-kernel = { path = "../processor/crates/mizar-kernel" }' >> "$W/probe/Cargo.toml"
fi
if [[ ${1-} = --pilot-*-160 || ${1-} = --pilot-assignment || ${1-} = --pilot-binding || ${1-} = --pilot-groups || ${1-} = --pilot-classification || ${1-} = --pilot-nat-add || $integrated = yes ]]; then
  echo 'mizar-syntax = { path = "../processor/crates/mizar-syntax" }' >> "$W/probe/Cargo.toml"
fi
if [[ $route = state ]]; then
  echo 'mizar-core = { path = "../processor/crates/mizar-core" }' >> "$W/probe/Cargo.toml"
fi
if [[ ${1-} = --pilot-openrow-158 ]]; then
  for dep in core vc; do
    echo "mizar-$dep = { path = \"../processor/crates/mizar-$dep\" }" >> "$W/probe/Cargo.toml"
  done
fi
if [[ ${1-} = --pilot-148 ]]; then
  cat >> "$W/probe/Cargo.toml" <<TOML
mizar-core = { path = "../processor/crates/mizar-core" }
mizar-lexer = { path = "../processor/crates/mizar-lexer" }
[[bin]]
name = "types"
path = "$PWD/$P/types.rs"
TOML
fi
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

# Restore the selected parsing file in scratch, keeping access to Git history.
if [[ $parsing != worktree ]]; then
  git clone -q --shared --no-checkout . "$W/baseline"
  cp -r formal tests "$W/baseline/"
  git show "$parsing":formal/source/parsing.miz > "$W/baseline/formal/source/parsing.miz"
  if [[ ${1-} = --pilot-original ]]; then
    git show "$parsing":formal/foundation/collection_lemmas.miz > "$W/baseline/formal/foundation/collection_lemmas.miz"
  fi
  cd "$W/baseline"
fi
if [[ $route = driver || $route = state || ${1-} = --pilot-original ]]; then
  (cd "$W/processor"; cargo build --offline --locked -p mizar-driver --bin cargo-mizar)
fi
if [[ $route = state ]]; then
  source "$P/comparison/state.sh"
  exit 0
fi
if [[ $route != legacy ]]; then
  exec bash "$P/comparison/imports.sh" "$W" "$@"
fi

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
git show 57ead5d2d1e9c0a4fbda84a817226716aeb96534:"$L" > "$W/old-pair-file"
{ cat "$W/pair"; sed -n '/^open theorem PlanPairInjective:/,/^end;/p' "$W/old-pair-file"; } > "$W/body"
sed -n '/^open theorem PlanPairInjective:/,+1p' "$W/old-pair-file" | sed 's/^open //;s/b = d$/b = d by FolPairDef;/' > "$W/law"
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

# The prefix needs the old graph on n and set members on m. R itself
# need not be a graph on the shorter domain.
cp "$W/ops" "$W/prefix"
cat >> "$W/prefix" <<'MIZ'
theorem PrefixInput:
  for R, n, m being set st fol_sequence(R, n) & fol_natural(m) & (m in n or m = n)
  holds fol_graph(R, n) & fol_set_members(m) by FolSequenceDef, FolNaturalDef, FolTransitiveDef;
MIZ
sed '/^  holds fol_graph/s/fol_graph(R, n)/fol_graph(R, m)/' "$W/prefix" > "$W/short"
# Preserve the old #121 intake test after moving the proved statement.
git show 0fec839a4d9e8377b654b888cd735840de3d777a:"$L" > "$W/original-lemmas"
for target in PlanSequencePrefix PlanAppendExistsUnique; do
  { cat "$W/ops"; sed -n "/^open theorem $target:/,/^end;/p" "$W/original-lemmas"; } > "$W/$target"
  grep -Fxq "open theorem $target:" "$W/$target"
done

# Base witnesses for Restrict, Intersect and Adjoin. Extract only the
# five defining clauses, omitting the unrelated property declarations.
sed -n '15,18p;21,22p;25p;27,37p;39,44p' \
  "$W/processor/tests/fixtures/x-data/foundation/src/relations.miz" > "$W/sets"
(cd "$W" && echo '67e908bd1c8aa50e5e9d6414e64df43959253d3b8414841e5166a7adffea78fd  sets' | sha256sum -c -)
while read -r file text; do
  { cat "$W/sets"; echo "$text"; } > "$W/$file"
done <<'CASES'
cut theorem Cut: for A, n being set holds for p being object holds (p in set_intersection(A,n) iff p in A & p in n) by SetIntersectionDef;
adjoin theorem Adjoin: for A, t being set holds for p being object holds (p in set_union(A,unordered_pair(t,t)) iff p in A or p = t) by SetUnionDef, UnorderedPairDef;
restrict theorem Restrict: for R, m, V, i, x being set holds (ordered_pair(i,x) in set_intersection(R,cartesian_product(m,V)) iff ordered_pair(i,x) in R & i in m & x in V) by SetIntersectionDef, CartesianProductDef, OrderedPairDef, UnorderedPairDef;
rows theorem Rows: for R, n, x, i, y being set holds (ordered_pair(i,y) in set_union(R,unordered_pair(ordered_pair(n,x),ordered_pair(n,x))) iff ordered_pair(i,y) in R or (i = n & y = x)) by SetUnionDef, UnorderedPairDef, OrderedPairDef;
CASES
sed '/^theorem/s/iff p in A \& p in n/iff p in A/' "$W/cut" > "$W/uncut"
sed '/^theorem/s/iff p in A or p = t/iff p = t/' "$W/adjoin" > "$W/lost"
sed '/^theorem/s/ \& x in V)/)/' "$W/restrict" > "$W/norange"
sed '/^theorem/s/i = n \& y = x/i = x \& y = n/' "$W/rows" > "$W/reversed"

# Keep Formal's pair and lookup here. Expose the needed instance of
# PlanPairInjective as a hypothesis, never as an admitted theorem.
cat "$W/sets" "$W/ops" > "$W/keep"
cp "$W/keep" "$W/last"
cat >> "$W/keep" <<'MIZ'
theorem Keep:
  for R, n, x, i, y being set st i <> n &
    (fol_pair(i,y) = fol_pair(n,x) implies i = n & y = x)
  holds (fol_value(set_union(R,unordered_pair(fol_pair(n,x),fol_pair(n,x))),i,y)
    iff fol_value(R,i,y)) by SetUnionDef, UnorderedPairDef, FolValueDef;
MIZ
cat >> "$W/last" <<'MIZ'
theorem Last:
  for R, n, x, y being set st not fol_value(R,n,y) &
    (fol_pair(n,y) = fol_pair(n,x) implies y = x)
  holds (fol_value(set_union(R,unordered_pair(fol_pair(n,x),fol_pair(n,x))),n,y)
    implies y = x) by SetUnionDef, UnorderedPairDef, FolValueDef;
MIZ
sed 's/st i <> n \&$/st/' "$W/keep" > "$W/anyslot"
sed 's/st not fol_value(R,n,y) \&$/st/' "$W/last" > "$W/stale"

# Run the unmodified modules both through the public interface loader and
# directly as local sources. Never fall back from a failed load to success.
cp "$F" "$W/fol"
cp "$W/processor/tests/fixtures/x-data/foundation/src/relations.miz" "$W/relations"
(cd "$W" && echo '47d905a18d4155400a09653c787bba32207177d047c429adcfafce085cf507cf  relations' | sha256sum -c -)
sed 's/fol_graph(R, n)/fol_graph(R, missing)/' "$F" > "$W/unbound"
sed 's/fol_zero -> set equals {}/fol_zero -> set equals fol_zero/' "$F" > "$W/circular"
relations_laws=(Adjoin Intersect RangeCut RangeWitness SingleRowRange RangeAtKey FirstOfTwo PrefixShape)
for law in "${relations_laws[@]}"; do
  { cat "$W/relations"; sed -n "/^theorem $law:/,/;$/p" "$P/comparison/witnesses.miz"; } > "$W/base-$law"
done
sed 's/p in A or p = t/p = t/' "$W/base-Adjoin" > "$W/dropold"
sed 's/p in A \& p in n/p in A/' "$W/base-Intersect" > "$W/keeptop"
sed 's/ordered_pair(i, x) in R \& i in m/i in m/' "$W/base-RangeCut" > "$W/cross"
sed 's/a = i \&/a = x \&/' "$W/base-RangeWitness" > "$W/wrongkey"
# Valid, but requires introducing a witness into the definition of range.
sed 's/ \& x in graph_range(R)//;s/by SetIntersectionDef,/by GraphRangeDef, SetIntersectionDef,/' \
  "$W/base-RangeCut" > "$W/covered"
{
  cat "$W/base-RangeWitness"
  echo 'theorem Covered: for R being set holds (for i, x being set st ordered_pair(i, x) in R holds x in graph_range(R))'
  echo '  by RangeWitness, GraphRangeDef;'
} > "$W/usewitness"

# Separate the original range from that of one row or one key. Keep
# the direct introduction attempt independent of all earlier theorems.
{
  cat "$W/base"
  sed -n '68,69p;73,76p' "$W/relations"
  echo 'theorem FromRow: for R,i,x being set st ordered_pair(i,x) in R holds x in graph_range(R) by GraphRangeDef;'
} > "$W/fromrow"
{
  sed '/^theorem FromRow:/d' "$W/fromrow"
  # Preserve the #121 block attempt independently of the later Restrict proof.
  cat <<'MIZ'
theorem Covered: for R being set holds (for i, x being set st ordered_pair(i, x) in R holds x in graph_range(R))
  proof
    let R be set;
    let i, x be set;
    assume Old: ordered_pair(i, x) in R;
    Key: (ex a being object st ordered_pair(a, x) in R)
    proof
      take i;
      thus thesis by Old;
    end;
    thus thesis by Key, GraphRangeDef;
  end;
MIZ
} > "$W/blockrange"
sed 's/holds x in graph_range/holds i in graph_range/' "$W/fromrow" > "$W/keyasvalue"
sed 's/graph_range(S) =/graph_range(R) =/' "$W/base-SingleRowRange" > "$W/onlyvalue"
sed 's/ in R \& x in V)/ in R)/' "$W/base-RangeAtKey" > "$W/unbounded"
sed 's/(y in graph_range(P) iff y = x)/not y in graph_range(P)/' "$W/base-FirstOfTwo" > "$W/lostrepeat"
sed 's/not ordered_pair(m, y) in P/ordered_pair(m, y) in P/' "$W/base-FirstOfTwo" > "$W/kepttail"
sed 's/cartesian_product(m, unordered_pair(x, y))/cartesian_product(m, graph_range(R))/' \
  "$W/base-FirstOfTwo" > "$W/projected"
sed 's/i in m \& x in V \& p =/i in m \& x in m \& p =/' "$W/base-PrefixShape" > "$W/valueaskey"

# Preserve the authored replacement theorem verbatim. Reconstruct its
# former open status separately and keep the Base length control distinct.
{
  sed -n '1,367p' "$F"
  sed '/^import /d' formal/foundation/{integers,collections,data}.miz
  sed '/^import /d; /^theorem ReplaceOutOfRangeInvalid:/,$d' formal/foundation/examples.miz
} > "$W/replaceops"
sed -n '/^theorem ReplaceOutOfRangeInvalid:/,/;$/p' formal/foundation/examples.miz > "$W/invalid"
cat "$W/replaceops" "$W/invalid" > "$W/replace"
(cd "$W" && echo '5e3194a6d566662afc604f89f3e9ac1ff91ef1b982f69240064d2acdfd54c997  replace' | sha256sum -c -)
sed 's/^theorem ReplaceOutOfRangeInvalid:/open &/' "$W/replace" > "$W/openreplace"
{
  cat "$W/replaceops"
  sed -n '10,13p' "$W/relations"
  sed 's/lib_replace(fol_zero, fol_zero,/lib_replace(fol_zero, empty_set,/;s/FolZeroDef/EmptySetValueDef/' "$W/invalid"
} > "$W/emptylength"
sed 's/^  not (lib_replace/  (lib_replace/' "$W/emptylength" > "$W/allow"
{
  cat "$W/replaceops"
  echo 'theorem NoReplace: for S, n, i, x, T being set st not i in n holds not lib_replace(S, n, i, x, T) by LibReplaceDef;'
} > "$W/outofrange"
sed '/^theorem NoReplace:/s/ st not i in n holds/ holds/' "$W/outofrange" > "$W/anyreplace"
echo 'theorem NoMember: for x being object holds not x in {};' > "$W/emptyliteral"

# Separate open status and proof-block intake from the mathematical goal.
{
  cat "$W/pair"
  echo 'theorem Form: for x, y being set holds fol_pair(x, y) = {{x}, {x, y}} by FolPairDef;'
} > "$W/form"
sed 's/^theorem/open theorem/' "$W/form" > "$W/openform"
sed 's/ by FolPairDef;/ proof let x, y be set; thus thesis by FolPairDef; end;/' "$W/form" > "$W/blockform"

# Change one projection, length or retained-key guard in the FOL module.
sed '/^theorem FolSequenceDomain:/,$s/fol_graph(R, n)/fol_graph(R, R)/' "$F" > "$W/wrongdomain"
sed '/^theorem FolPrefixAtLength:/,$s/ \& m = n holds/ holds/' "$F" > "$W/anylength"
sed '/^theorem FolPrefixRow:/,$s/st i in m \& fol_value/st fol_value/' "$F" > "$W/anyrow"

# Isolate the entire absent branch, retaining the explicit witness and
# uniqueness. Quantify the local map premise instead of assuming a lemma.
{
  cat "$W/ops"
  sed -n '/^  Absent:/,/;$/p' "$L" |
    sed 's/^  Absent:/theorem AbsentResult: for R, A, k being set st lib_map(R, A) holds/;s/by Map, /by /'
} > "$W/absentresult"
sed '/^theorem AbsentResult:/s/not k in A/k in A/' "$W/absentresult" > "$W/presentnone"

# X-DATA uses the X-NUM pair and names the correspondence to X-REL.
D="$W/processor/tests/fixtures/x-data/foundation/src"
sed -n '4,7p' "$D/numeric.miz" > "$W/numeric-pair"
{ cat "$W/numeric-pair"; sed -n '5,9p' "$D/finite.miz"; } > "$W/numeric"
cat "$W/relations" "$W/pair" "$W/numeric" > "$W/pairs"
(cd "$W" && echo 'ed4fea420782cbc916fc6fc4ed9293e89be92b5d7eb30ef686dc95016a522cba  pairs' | sha256sum -c -)
{
  cat "$W/pairs"
  sed -n '/^theorem PairForms:/,/;$/p' "$P/comparison/witnesses.miz"
} > "$W/forms"
sed '/^theorem PairForms:/,$s/numeric_pair(i, x) = {{i, x}, {i}}/numeric_pair(i, x) = {{i, x}, {x}}/' "$W/forms" > "$W/swapkey"
{
  cat "$W/pair" "$W/numeric-pair"
  echo 'theorem SameCode: for i, x being set holds fol_pair(i, x) = numeric_pair(i, x) by FolPairDef, NumericPairDef;'
} > "$W/samecode"
{
  cat "$W/base" "$W/numeric"
  echo 'theorem Correspond: for i, x being set holds (finite_pair_correspondence i, x) by FinitePairCorrespondence, NumericPairDef, OrderedPairDef, UnorderedPairDef;'
} > "$W/correspond"

echo 'theorem Hit: for x being set holds x in {x};' > "$W/singletonmember"

cat "$W/relations" "$W/ops" > "$W/base-ops"
comparison_laws=(EmptyGraphAgreement EmptyCut EmptyReads PrefixRow)
for law in "${comparison_laws[@]}"; do
  { cat "$W/base-ops"; sed -n "/^theorem $law:/,/;$/p" "$P/comparison/witnesses.miz"; } > "$W/$law"
done
sed 's/iff i in m \& (fol_value R/iff (fol_value R/' "$W/PrefixRow" > "$W/allkeys"
# Valid strengthening. Supply only the pair test and try range introduction.
sed '/^theorem PrefixRow:/,$ {
  /ordered_pair(i, x) in cartesian_product/s/ \&$/ holds/
  /((fol_value R, i, x) implies/d
  s/by FolValueDef,/by GraphRangeDef, FolValueDef,/
}' "$W/PrefixRow" > "$W/nocover"
sed 's/graph_domain(empty_set) = empty_set/graph_domain(empty_set) = unordered_pair(empty_set, empty_set)/' "$W/EmptyGraphAgreement" > "$W/extrakey"
sed 's/P = empty_set/P = R/' "$W/EmptyCut" > "$W/uncropped"
sed 's/ \& (fol_natural i)//' "$W/EmptyReads" > "$W/anyobject"
{
  sed -n '8,10p' "$F"
  sed -n '10,13p' "$W/relations"
  echo 'theorem ZeroAgreement: fol_zero = empty_set by FolZeroDef, EmptySetValueDef;'
} > "$W/zeroagreement"
{
  cat "$W/base-ops"
  echo 'theorem EmptyNatural: (fol_natural empty_set) by EmptySetValueDef, FolNaturalDef, FolSubsetDef, FolTransitiveDef, FolSetMembersDef, FolZeroDef;'
} > "$W/emptynatural"
{
  cat "$W/base-ops"
  echo 'theorem EmptyFinite: (fol_finite empty_set) by EmptySetValueDef, FolFiniteDef, FolSetMembersDef, FolSequenceDef, FolGraphDef;'
} > "$W/emptyfinite"

{ cat "$W/base-ops" "$W/numeric"; sed '/^import /d' "$P/comparison/witnesses.miz"; } > "$W/witnesses"

# Try the original goals with direct citations in scratch. No open
# declaration or draft proof is supplied as a premise.
for law in PairAgreement Restrict PlanSequencePrefix; do
  source_file="$P/comparison/witnesses.miz"
  prelude=base-ops
  cites="FolGraphDef, FolPairDef, SetIntersectionDef, CartesianProductDef, GraphRangeDef, OrderedPairDef, UnorderedPairDef"
  if [[ $law = PlanSequencePrefix ]]; then
    source_file="$L"
    prelude=fol
    cites="FolSequenceDomain, FolPrefixAtLength, FolPrefixRow, FolSequenceDef, FolGraphDef, FolNaturalDef, FolTransitiveDef, FolSubsetDef, FolValueDef"
  fi
  {
    cat "$W/$prelude"
    sed -n -E "/^(open )?theorem $law:/,/^(proof|  by )/{ /^(proof|  by )/d; s/^open //; p; }" "$source_file"
    echo "  by $cites;"
  } > "$W/try-$law"
  grep -Fxq "theorem $law:" "$W/try-$law"
done

# Check the clean prefixes in declaration order. No status or proof edits
# on the successful path. Keep all definitions, including the structures.
{
  cat "$F"
  sed '/^import /d' formal/foundation/{integers,collections,data}.miz
} > "$W/libs"
{
  cat "$W/libs"
  sed '/^import /d; /^:: For a zero-length prefix/,$d' "$W/original-lemmas"
} > "$W/reads"
{
  cat "$W/libs"
  sed '/^import /d' formal/source/syntax.miz
  sed '/^import /d; /^definition$/,$d' formal/source/examples.miz
} > "$W/slices"
(cd "$W" && sha256sum -c - <<'HASHES'
9d14a52c57dff59aa3e0e3f6a614c8c2b8db5a32faa8c13ce80f6d08d2004ec4  reads
30b10a7a276530d036e8feb0201dab1ad4fdc6c60b8fa793f58ec213195bc650  slices
HASHES
)
sed '/^theorem LibOutsideUnique:/,$s/ st not i in n holds/ holds/' "$W/reads" > "$W/readhit"
sed '/^theorem LibOutsideUnique:/,$s/ \& fol_natural(i)//' "$W/reads" > "$W/readjunk"
sed '/^theorem LibOutsideUnique:/,$s/lib_map(R, n) iff/fol_finite(n) iff/' "$W/reads" > "$W/badmap"
sed '/^theorem LibReplaceBounds:/,$s/fol_value(T, i, x)/fol_value(R, i, x)/' "$W/reads" > "$W/oldvalue"
sed '/^theorem LibReadHit:/,$s/ st r <> lib_none holds/ holds/' "$W/reads" > "$W/allowmiss"
sed '/^theorem LibReadHit:/,$s/lib_map(R, A) \& k in A/lib_map(R, A) \& fol_natural(k) \& k in A/' "$W/reads" > "$W/naturalkey"
sed '/^theorem LibOutsideSequence:/,/^  by /s/iff fol_natural(i) \& r/iff r/' "$W/reads" > "$W/untyped"
sed '/^theorem LibOutsideSequence:/,/^  by /s/holds not lib_replace/holds lib_replace/' "$W/reads" > "$W/extend"
sed '/^theorem LibReadSameValue:/,/^  by /s/fol_pair(i, x)/fol_pair(x, i)/' "$W/reads" > "$W/reversepair"
sed '/^theorem LibReplaceAtKey:/,$s/fol_pair(i, y) in T/fol_pair(i, y) in S/' "$W/reads" > "$W/stalerow"
sed '/^theorem LibReplaceAtKey:/,$s/lib_replace(T, n, i, x, T)/lib_replace(T, n, i, x, S)/' "$W/reads" > "$W/undo"
sed '/^theorem SrcSliceEndPosition:/,$s/ st not i in n holds/ holds/' "$W/slices" > "$W/interior"
sed '/^theorem SrcSliceEndPosition:/,$s/i, n, B) implies i = n/i, n, B) implies i <> n/' "$W/slices" > "$W/endsuffix"
sed '/^theorem SrcTokenSource:/,$s/fol_graph(S, n)/fol_graph(T, n)/' "$W/slices" > "$W/tokencount"
sed '/^theorem SrcSliceBounds:/,$s/(h in n or h = n)/h in n/' "$W/slices" > "$W/stricthigh"
sed '/^theorem SrcZeroWidthGuard:/,$s/ \& i <> n//' "$W/slices" > "$W/noeof"
sed '/^theorem SrcNonnaturalEmptySliceInvalid:/,$s/st not /st /' "$W/slices" > "$W/natural"
sed '/^theorem SrcNonnaturalEmptySliceInvalid:/,$s/ by SrcSliceDef;/;/' "$W/slices" > "$W/nocite"
sed 's/^theorem SrcNonnaturalEmptySliceInvalid:/open &/' "$W/slices" > "$W/openslice"

if [[ ${1-} = --imports* ]]; then
  bash "$P/comparison/imports.sh" "$W" "$1"
  exit
fi

# Retry the original formulas in isolation. Do not admit any open item.
for claim in SrcEmptySliceAtEof SrcEmptySlicePastEofInvalid SrcReversedSliceInvalid; do
  {
    sed '/^:: #16\. This slice/,$d' "$W/slices"
    sed -n -E "/^(open )?theorem $claim:/,+1 { s/^open //; s/;$//; p; }" formal/source/examples.miz
    echo '  by SrcSliceDef, SrcSliceBounds, SrcSliceEndPosition, FolZeroDef, FolOneDef, FolTwoDef;'
  } > "$W/$claim"
  grep -Fxq "theorem $claim:" "$W/$claim"
done

# The two structure guards need no fixture definitions. Keep the new
# justifications intact and remove only the open modifier in scratch.
guards=(SrcWrongVersionInvalid SrcDiagnosticsCannotEnterS0)
for claim in "${guards[@]}"; do
  {
    sed '/^:: #16\. This slice/,$d' "$W/slices"
    sed -n "/^open theorem $claim:/,/;$/ { s/^open //; p; }" formal/source/examples.miz
  } > "$W/$claim"
  grep -Fxq "theorem $claim:" "$W/$claim"
done

# The first three encoding goals need only five SAT definitions beyond ops.
# Keep each isolated. Do not admit an open item or assume PlanGraphLookup.
E=formal/fol/encoding.miz
G=formal/fol/encoding_lemmas.miz
{ cat "$W/ops"; sed -n '28,50p;84,100p' "$E"; } > "$W/satops"
{
  cat "$W/satops"
  sed -n '/^open theorem PlanSatAdditionCorrespondence:/,/;$/ { s/^open //; p; }' "$G"
} > "$W/satadd"
for name in PlanSatAppendCorrespondence PlanSatChildBeforeParent; do
  {
    cat "$W/satops"
    sed -n "/^open theorem $name:/,/^end;/ { s/^open //; p; }" "$G"
  } > "$W/$name"
  sed '/^proof$/,$d' "$W/$name" > "$W/try-$name"
done
echo '  by SatAppendDef, LibAppendDef, FolSequenceDef, FolGraphDef, FolSuccessorDef;' >> "$W/try-PlanSatAppendCorrespondence"
echo '  by SatAppendDef, SatPathDef, SatBeforeDef, SatPathBeforeDef, FolSuccessorDef, FolZeroDef, FolNaturalDef;' >> "$W/try-PlanSatChildBeforeParent"

# Compare the trace constraints for arbitrary fixed witnesses. Split off
# the step so the endpoint check still applies when there are no steps.
I=formal/foundation/integers.miz
{
  cat "$W/satops"
  echo 'theorem Endpoints: for a, b, c, D, n being set holds ('
  sed -n '31,33 { s/ex T, n being set st //; s/\bT\b/D/g; 33s/ &$//; p; }' "$E"
  echo '  iff'
  sed -n '9,11 { s/(ex D, n being set st //; 11s/ &$/);/; p; }' "$I"
  echo 'theorem Step: for D, b, i, j, x, y being set st i in b holds ('
  sed -n '35 { s/\bT\b/D/g; s/);$//; p; }' "$E"
  echo '  iff'
  sed -n '13,14 { 14s/));$/);/; p; }' "$I"
  echo 'theorem CopyBack: for path, i, x, y being set st fol_value(path, i, y) & x = y holds fol_value(path, i, x);'
  echo 'theorem Last: for path, n, side, child being set st lib_append(path, n, side, child) holds fol_value(child, n, side) by LibAppendDef;'
  echo 'theorem NewBit: for path, side, child, x being set st sat_append(path, side, child) & x = side holds x in fol_two by SatAppendDef;'
} > "$W/satsteps"
sed '/^theorem Endpoints:/,/;$/s/(fol_value(D, b, c))/(fol_value(D, b, a))/' "$W/satsteps" > "$W/wrongend"
sed '/^theorem Step:/,/;$/s/(fol_value(D, j, y))/(fol_value(D, i, y))/' "$W/satsteps" > "$W/wrongstep"
sed '/^theorem CopyBack:/s/ & x = y//' "$W/satsteps" > "$W/anycopy"
sed '/^theorem Last:/s/holds fol_value(child/holds fol_value(path/' "$W/satsteps" > "$W/oldlast"
sed '/^theorem NewBit:/s/ & x = side//' "$W/satsteps" > "$W/anybit"

# Two independent existential binders, even with identical spellings.
cat > "$W/binders" <<'MIZ'
definition
  let A be set;
  pred HitDef: hit(A) means ex x being set st x in A;
end;
definition
  let A be set;
  pred HasDef: has(A) means ex y being set st y in A;
end;
theorem Same: for A being set holds (hit(A) iff has(A)) by HitDef, HasDef;
MIZ
sed 's/ex y being set st y in A/ex x being set st x in A/' "$W/binders" > "$W/spelling"
sed 's/ex y being set st y in A/hit(A)/' "$W/binders" > "$W/shared"
sed 's/means hit(A)/means not hit(A)/' "$W/shared" > "$W/complement"
(cd "$W" && sha256sum -c - <<'HASHES'
2aa935d656e04a56509a206a2a6ec4e544b428d6fe09071ad50942afa3fce65a  satsteps
bf9c0257cd68f90f8f6a3c57c0fe4223f23a8246e3d1893cdb01a3fb4374ce05  satadd
705f33ad4c4e56c482a1766e9fe55a264a40eda702cd032e40baea594594d4a1  PlanSatAppendCorrespondence
0d69a6ac640908b10ecbe326730607733146e42351dde93e5b562123c502c4d0  PlanSatChildBeforeParent
HASHES
)

if [[ ${1-} = --proofs-140 || ${1-} = --cuts-* || ${1-} = --before-146 || ${1-} = --after-146 ]]; then
  # The comparison inputs below use X-DATA from the archived processor.
  C="$P/comparison/witnesses.miz"
  sed '/^theorem Restrict:/,$d' "$W/witnesses" > "$W/comparison"
  { cat "$W/base-ops"; sed -n '/^theorem PairAgreement:/,/;$/p' "$C"; } > "$W/agreement"
  sed '/^theorem PairAgreement:/,$s/ordered_pair(i, x)/ordered_pair(x, i)/' "$W/agreement" > "$W/swapcode"
  sed '/^theorem PairAgreement:/,$s/, UnorderedPairDef;/;/' "$W/agreement" > "$W/nopair"
  { cat "$W/relations"; sed -n '/^theorem BaseRestrict:/,/^end;/p' "$C"; } > "$W/basecut"
  sed '/^theorem BaseRestrict:/,$s/i in m \& p =/x in m \& p =/' "$W/basecut" > "$W/values"
  sed '/^theorem BaseRestrict:/,$s/iff p in R \&/iff/' "$W/basecut" > "$W/product"
  sed '/^theorem BaseRestrict:/,$s/CartesianProductDef, GraphRangeDef,/CartesianProductDef,/' "$W/basecut" > "$W/norangeproof"
  # Same explicit witness and citations. Change just the pair application.
  { cat "$W/base-ops"; sed -n '/^theorem Restrict:/,$p' "$C"; } > "$W/formalcut"
  sed '/^theorem Restrict:/,$s/i in m \& p =/x in m \& p =/' "$W/formalcut" > "$W/wrongcut"
  sed '/^theorem Restrict:/,$s/p = fol_pair(i, x)/p = ordered_pair(i, x)/' "$W/formalcut" > "$W/orderedcut"
  {
    cat "$W/pair"
    echo 'theorem Transfer: for R, i, x being set st fol_pair(i, x) in R holds {{i}, {i, x}} in R by FolPairDef;'
  } > "$W/transfer"
  echo 'theorem Transfer: for R, p, q being set st p = q & p in R holds q in R;' > "$W/variables"
  sed 's/p = q \& //' "$W/variables" > "$W/unequal"
  {
    cat "$W/base-ops"
    echo 'theorem Transfer: for R, i, x being set st fol_pair(i, x) = ordered_pair(i, x) &'
    echo '  fol_pair(i, x) in R holds ordered_pair(i, x) in R by FolPairDef, OrderedPairDef, UnorderedPairDef;'
  } > "$W/equalpairs"
  {
    cat "$W/relations"
    sed '/^  by FolSequenceDomain,/,$d' "$W/try-PlanSequencePrefix"
    cat <<'MIZ'
proof
  let R, n, m be set;
  assume Input: fol_sequence(R, n) & fol_natural(m) & (m in n or m = n);
  take set_intersection(R, cartesian_product(m, graph_range(R)));
  thus thesis by Input, FolSequenceDef, FolGraphDef, FolNaturalDef, FolTransitiveDef, FolSetMembersDef,
    FolSubsetDef, FolValueDef, FolPairDef, SetIntersectionDef, CartesianProductDef,
    GraphRangeDef, OrderedPairDef, UnorderedPairDef;
end;
MIZ
  } > "$W/prefixcut"
  { cat "$W/reads"; sed -n '/^theorem LibPrefixAtZero:/,/^end;/p' "$L"; } > "$W/zero"
  sed 's/take fol_zero;/take R;/' "$W/zero" > "$W/oldgraph"
  {
    cat "$F"
    sed '/^import /d' formal/fol/rup.miz
    sed -n '173,177p;191,196p' "$E"
    sed -n '/^open theorem PlanSatExclusionTruth:/,/^end;/ { s/^open //; p; }' "$G"
  } > "$W/exclusion"
  sed '/^proof$/,$d' "$W/exclusion" > "$W/try-exclusion"
  echo '  by SatExcludeRowDef, RupValuationDef, RupClauseTrueDef, RupLiteralTrueDef, FolSequenceDef, FolGraphDef, FolPairDef;' >> "$W/try-exclusion"
  (cd "$W" && sha256sum -c - <<'HASHES'
b49936dc7c1331c7241c2bf8b971d302f022aadaf4e272b03d930ca14c4138c3  formalcut
af9c6a6abdb070c6c7489b59f7a2f69ebcdb53187eab1e16a34343640ffdb968  orderedcut
12d0769d12bc2d58ff6ac4427dda53a42ef1687f619202af336cc225c6e2c9c9  prefixcut
cce66d92cb1901460465e7b856dc4d1e4c99d4449887253572c5871d0ba6559f  exclusion
5d0750e043ad4ebd5b75f48332095f31abf6b6deff04287987c173f6be18bda8  try-exclusion
HASHES
  )
  if [[ $1 != --before-146 && $1 != --after-146 ]]; then
    bash "$P/comparison/imports.sh" "$W" "$1"
  fi
fi

cd "$W/unit"
# Pin the ordered prefix of item IDs, including the three FOL theorems
# for reads and slices. Top-level block and item counts can differ.
# Check each remaining theorem ID in order, including namespace and position.
matches_result() (
  shopt -u nocasematch
  local file=$1 count=$2 layout=$3
  shift 3
  local n=$((count - $#)) block digest actual theorem expected
  local -a lines
  # Bash strings cannot preserve a NUL. Compare bytes before reading lines.
  LC_ALL=C tr -d '\000' < "$file" | cmp -s "$file" - || return 1
  # mapfile -t would also accept a final identifier without its LF.
  tail -c 1 "$file" | cmp -s - <(printf '\n') || return 1
  mapfile -t lines < "$file" || return 1
  [[ ${#lines[@]} = $((count + 2)) && ${lines[0]} = "collected $count" &&
     ${lines[1]} = "checked $count" ]] || return 1
  block=$n
  case $layout in
    pair)        digest=06dfa82259dc11ecaea0d8b3c1229015a65f057e9d2fffc643d7c0d8086e754c ;;
    ordered)     digest=b9f8c903cff8e65d86775cd4ed88054d50425e3d4a28d5cb7815cb0bbf5aca42 ;;
    ops)         digest=d123722af15faa705d46614cdc326bb53de5e0df68efb1ed5839f298db7dd758 ;;
    sets)        digest=a3e1a0e9267bb82c0d0f6fb26127f5898fcb8b83688c0152a8f3b256faeb2782; block=4 ;;
    sets-ops)    digest=b3b3a6d02a239d38f8e2e9240c67a94e030747c95b06c79b56034a4a2dad5c06; block=28 ;;
    fol)         digest=0e7054d4a5783fd5d9da5c26b859e396ac66798b2200a398a78fae08f4dbc962 ;;
    literal)     digest=e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 ;;
    fromrow)     digest=0decd953360151aba2fbc4a50f528b882d5295a2481381415a635d296002c02d ;;
    replaceops)  digest=f334a72651392be0826fb75b02696a1d8ba73d7db877ca45226a0f2bd72821a6 ;;
    emptylength) digest=6d227a88fe19c29141febe181a364e8c1d8823d80b865e7b759d7a62659a117f ;;
    relations)   digest=5a922acb847b79550933cf1d177466f471ab808d809bc586577ea921bac88ac1; block=17 ;;
    pairs)       digest=b0f11128d7a41717f1cc4ce2cb0c14cfc7c8ed016538f7e64a05a11e0a9e5db1; block=20 ;;
    prefix)      digest=9e4e9d9e1aade0d7dafc029a2ba8eb13258a979c01668adaa512b0afb94075ef; block=77 ;;
    base-ops)    digest=34a3e15524a40427ca81c14332a7239aea8ca509878775e350a5fe830032e6e5; block=41 ;;
    comparison)  digest=8d975dc8ef2e55ccdd49259774f0e5234a66012b4533382a4aa6e1cb9a743013; block=43 ;;
    satops)      digest=f2ff2393479de98d943fb3ede8976dd69705ff575a8f8416c81f08b456c413e0 ;;
    shared)      digest=fb40e052bebfbf274952ca8f173000b8818276083bd0a366469748f4075b461e ;;
    reads)       digest=b717a0ebf4a7171bfb515db3d1d389902dbbe4fb123109cc38cd97a19b342877 ;;
    slices)      digest=4142e3628d1e1f29449fa98a55984c84b4401cc3c9e50c00bcb0932f43b9f57c ;;
    *) return 1 ;;
  esac
  actual=$(head -n "$((n+2))" "$file" | tail -n +3 | sha256sum) || return 1
  [[ $actual = "$digest  -" ]] || return 1
  for theorem in "$@"; do
    expected="contribution=0:namespace=sample:owner=theorem#$block:shell=theorem:kind=theorem:name=$theorem"
    expected+=":notation=_:arity=_:definition=theorem:registration=_"
    expected+=":policy=non-overloadable:slot=non-overloadable:_:theorem:_"
    [[ ${lines[n+2]} = "$expected" ]] || return 1
    ((n+=1, block+=1))
  done
)

# On refusal the only allowed stdout is the exact collection line,
# and only if collection was reached. A success must be silent on stderr.
matches_streams() {
  local out=$1 err=$2 count=$3 error=$4
  if [[ -z $error ]]; then
    [[ ! -s $err ]]
    return
  fi
  printf 'Error: "%s"\n' "$error" | cmp -s - "$err" || return 1
  if [[ $count = 0 ]]; then
    [[ ! -s $out ]]
  else
    printf 'collected %s\n' "$count" | cmp -s - "$out"
  fi
}

runner=local
check_case() {
  local c=$1 count=$2 error=${3:-} rc=0
  cp "$W/$c" src/sample.miz
  "$W/target/debug/$runner" sample > "$W/$c.out" 2> "$W/$c.err" || rc=$?
  echo "$rc" > "$W/$c.status"
  echo "$runner $c ($rc)"
  head -2 "$W/$c.out"
  cat "$W/$c.err"
  matches_streams "$W/$c.out" "$W/$c.err" "$count" "$error"
  if [[ -z $error ]]; then
    [[ $rc = 0 ]]
    matches_result "$W/$c.out" "$count" "${@:4}" || {
      echo "$c: unexpected result, expected $count items for ${*:4}" >&2
      exit 1
    }
  else
    [[ $rc = 1 ]]
  fi
}

# Isolate the first-parent edge of processor #146. Same 48 items and
# proof, with a Base-pair positive and a value-filter negative on both.
if [[ ${1-} = --before-146 || ${1-} = --after-146 ]]; then
  runner=direct
  check_case orderedcut 48 '' base-ops Restrict
  check_case wrongcut 48 kernel.theorem.unproved
  if [[ $1 = --before-146 ]]; then
    check_case formalcut 48 kernel.theorem.unproved
  else
    check_case formalcut 48 '' base-ops Restrict
  fi
  exit 0
fi

if [[ ${1-} = --cuts-* ]]; then
  runner=direct
  check_case witnesses 65 '' comparison Adjoin Intersect RangeCut RangeWitness PairForms \
    PairAgreement EmptyGraphAgreement EmptyCut EmptyReads SingleRowRange RangeAtKey \
    FirstOfTwo PrefixRow PrefixShape BaseRestrict Restrict
  check_case transfer 2 '' pair Transfer
  check_case equalpairs 48 '' base-ops Transfer
  check_case orderedcut 48 '' base-ops Restrict
  check_case formalcut 48 '' base-ops Restrict
  check_case wrongcut 48 kernel.theorem.unproved
  check_case unequal 1 kernel.theorem.unproved
  if [[ $1 = --cuts-149 ]]; then
    check_case prefixcut 84 '' prefix PlanSequencePrefix
  else
    check_case prefixcut 84 kernel.theorem.unproved
  fi
  check_case try-PlanSequencePrefix 61 kernel.theorem.unproved
  exit 0
fi

if [[ ${1-} = --proofs-140 ]]; then
  runner=direct
  check_case comparison 64 '' comparison Adjoin Intersect RangeCut RangeWitness PairForms \
    PairAgreement EmptyGraphAgreement EmptyCut EmptyReads SingleRowRange RangeAtKey \
    FirstOfTwo PrefixRow PrefixShape BaseRestrict
  check_case agreement 48 '' base-ops PairAgreement
  check_case basecut 24 '' relations BaseRestrict
  check_case orderedcut 48 '' base-ops Restrict
  check_case variables 1 '' literal Transfer
  check_case zero 111 '' reads LibOutsideUnique LibReplaceBounds LibReadHit \
    LibOutsideSequence LibReadSameValue LibReplaceAtKey LibPrefixAtZero
  for c in swapcode nopair formalcut equalpairs; do check_case "$c" 48 kernel.theorem.unproved; done
  for c in values product norangeproof; do check_case "$c" 24 kernel.theorem.unproved; done
  check_case unequal 1 kernel.theorem.unproved
  check_case transfer 2 kernel.theorem.unproved
  check_case prefixcut 84 kernel.theorem.unproved
  check_case oldgraph 111 kernel.theorem.unproved
  check_case binders 3 '' shared Same
  check_case satadd 30 kernel.theorem.unproved
  check_case exclusion 0 subset.source.unsupported_or_inconsistent
  check_case try-exclusion 81 kernel.theorem.unproved
  exit 0
fi

# Only the new kernel comparison. Leave the #121 outcomes below intact.
if [[ ${1-} = --local-135 ]]; then
  runner=direct
  sed 's/^  not (lib_replace/  (lib_replace/' "$W/replace" > "$W/positive"
  sed 's/LibReplaceDef, FolZeroDef/LibReplaceDef/' "$W/replace" > "$W/nozero"
  sed 's/LibReplaceDef, FolZeroDef/FolZeroDef/' "$W/replace" > "$W/noreplace"
  check_case replace 106 '' replaceops ReplaceOutOfRangeInvalid
  for c in positive nozero noreplace; do check_case "$c" 106 kernel.theorem.unproved; done
  check_case openreplace 0 subset.source.unsupported_or_inconsistent
  check_case emptyliteral 1 '' literal NoMember
  check_case fromrow 4 '' fromrow FromRow
  check_case keyasvalue 4 kernel.theorem.unproved
  check_case covered 24 '' relations RangeCut
  check_case cross 24 kernel.theorem.unproved
  check_case try-PlanSequencePrefix 61 kernel.theorem.unproved
  check_case satadd 30 kernel.theorem.unproved
  check_case SrcReversedSliceInvalid 191 kernel.theorem.unproved
  check_case SrcEmptySlicePastEofInvalid 191 kernel.theorem.unproved
  exit 0
fi

check_case ops 24 '' ops
check_case slot 25 '' ops Row
check_case absent 25 '' ops Absent
check_case missing 25 '' ops Missing
check_case outside 25 '' ops Outside
# Same definitions, counts and theorem position, different theorem.
if matches_result "$W/absent.out" 25 ops Row; then
  echo 'accepted Absent in place of Row' >&2
  exit 1
fi
# Even when invoked with bash -O nocasematch, only the exact case matches.
if matches_result "$W/slot.out" 25 ops row; then
  echo 'accepted Row in place of row' >&2
  exit 1
fi
# Insert a NUL and trailing bytes immediately after the correct final ID.
head -c -1 "$W/slot.out" > "$W/no-lf.out"
{ cat "$W/no-lf.out"; printf '\0extra\n'; } > "$W/nul.out"
for mode in -u -s; do (
  shopt "$mode" nocasematch
  matches_result "$W/slot.out" 25 ops Row
  for bad in nul no-lf; do
    if matches_result "$W/$bad.out" 25 ops Row; then
      echo "accepted $bad output with shopt $mode nocasematch" >&2
      exit 1
    fi
  done
); done
# Preserve the count, theorem and owner. A renamed or exchanged definition
# must fail even if the altered row still has a valid definition ID.
sed '3s/fol_zero/Fol_zero/g' "$W/slot.out" > "$W/renamed.out"
sed '3{h;d;};4G' "$W/slot.out" > "$W/reordered.out"
for bad in renamed reordered; do
  if matches_result "$W/$bad.out" 25 ops Row; then
    echo "accepted $bad definitions" >&2
    exit 1
  fi
done
check_case absentresult 25 '' ops AbsentResult
check_case presentnone 25 kernel.theorem.unproved
# Extra output must fail even after an otherwise correct transcript.
for ext in out err; do
  { cat "$W/presentnone.$ext"; echo unexpected; } > "$W/extra.$ext"
done
if matches_streams "$W/presentnone.out" "$W/extra.err" 25 kernel.theorem.unproved ||
   matches_streams "$W/extra.out" "$W/presentnone.err" 25 kernel.theorem.unproved ||
   matches_streams "$W/slot.out" "$W/extra.err" 25 ''; then
  echo 'accepted an unexpected diagnostic or progress line' >&2
  exit 1
fi
# Present is a valid obligation still unproved, not a negative example.
for c in present anykey nonatural anyindex old noappend; do
  check_case "$c" 25 kernel.theorem.unproved
done
check_case read 25 kernel.definition.existence
check_case pair 1 '' pair
check_case body 0 subset.source.unsupported_or_inconsistent
check_case direct 2 kernel.theorem.unproved
check_case ordered 3 '' ordered PlanPairInjective
check_case uncited 3 kernel.theorem.unproved
check_case swapped 3 kernel.theorem.unproved
check_case bridge 4 kernel.theorem.unproved
check_case prefix 25 '' ops PrefixInput
check_case short 25 kernel.theorem.unproved
check_case PlanSequencePrefix 0 subset.source.unsupported_or_inconsistent
check_case PlanAppendExistsUnique 0 subset.source.unsupported_or_inconsistent
check_case cut 6 '' sets Cut
check_case adjoin 6 '' sets Adjoin
check_case restrict 6 '' sets Restrict
check_case rows 6 '' sets Rows
for c in uncut lost norange reversed; do check_case "$c" 6 kernel.theorem.unproved; done
check_case keep 30 '' sets-ops Keep
check_case last 30 '' sets-ops Last
check_case anyslot 30 kernel.theorem.unproved
check_case stale 30 kernel.theorem.unproved

cp "$W/fol" "$W/loadfol"
cp "$W/relations" "$W/loadrelations"
check_case loadfol 0 'load: declaration.unsupported-interface'
check_case loadrelations 0 'load: declaration.unsupported-notation'

runner=direct
check_case form 2 '' pair Form
check_case openform 0 subset.source.unsupported_or_inconsistent
check_case blockform 0 subset.source.unsupported_or_inconsistent
check_case fol 60 '' fol FolSequenceDomain FolPrefixAtLength FolPrefixRow
if matches_result "$W/fol.out" 60 fol FolPrefixAtLength FolSequenceDomain FolPrefixRow; then
  echo 'accepted reversed theorem names' >&2
  exit 1
fi
check_case wrongdomain 60 kernel.theorem.unproved
check_case anylength 60 kernel.theorem.unproved
check_case anyrow 60 kernel.theorem.unproved
check_case unbound 0 checker.definition.unknown
check_case circular 0 checker.definition.circular
check_case replaceops 105 '' replaceops
check_case openreplace 0 subset.source.unsupported_or_inconsistent
check_case replace 106 kernel.theorem.unproved
check_case outofrange 106 '' replaceops NoReplace
check_case anyreplace 106 kernel.theorem.unproved
check_case emptylength 107 '' emptylength ReplaceOutOfRangeInvalid
check_case allow 107 kernel.theorem.unproved
check_case emptyliteral 1 kernel.theorem.unproved
check_case relations 23 '' relations
for law in "${relations_laws[@]}"; do
  check_case "base-$law" 24 '' relations "$law"
done
for c in dropold keeptop cross wrongkey covered; do check_case "$c" 24 kernel.theorem.unproved; done
check_case usewitness 25 kernel.theorem.unproved
check_case fromrow 4 kernel.theorem.unproved
check_case blockrange 0 subset.source.unsupported_or_inconsistent
check_case keyasvalue 4 kernel.theorem.unproved
for c in onlyvalue unbounded lostrepeat kepttail projected valueaskey; do
  check_case "$c" 24 kernel.theorem.unproved
done
check_case witnesses 0 subset.source.unsupported_or_inconsistent
check_case forms 27 '' pairs PairForms
check_case swapkey 27 kernel.theorem.unproved
check_case samecode 3 kernel.theorem.unproved
check_case correspond 5 kernel.theorem.unproved
check_case singletonmember 1 kernel.theorem.unproved
check_case zeroagreement 3 kernel.theorem.unproved
for law in "${comparison_laws[@]}"; do
  check_case "$law" 48 '' base-ops "$law"
done
for c in extrakey uncropped anyobject emptynatural emptyfinite allkeys nocover; do
  check_case "$c" 48 kernel.theorem.unproved
done
check_case try-PairAgreement 48 kernel.theorem.unproved
check_case try-Restrict 48 kernel.theorem.unproved
check_case try-PlanSequencePrefix 61 kernel.theorem.unproved
check_case reads 110 '' reads LibOutsideUnique LibReplaceBounds LibReadHit \
  LibOutsideSequence LibReadSameValue LibReplaceAtKey
for c in readhit readjunk badmap oldvalue allowmiss naturalkey untyped extend reversepair stalerow undo; do
  check_case "$c" 110 kernel.theorem.unproved
done
check_case slices 191 '' slices SrcSliceBounds SrcZeroWidthGuard SrcSliceEndPosition SrcTokenSource SrcNonnaturalEmptySliceInvalid
for c in stricthigh noeof natural nocite interior endsuffix tokencount; do check_case "$c" 191 kernel.theorem.unproved; done
check_case openslice 0 subset.source.unsupported_or_inconsistent
for claim in SrcEmptySliceAtEof SrcEmptySlicePastEofInvalid SrcReversedSliceInvalid "${guards[@]}"; do
  check_case "$claim" 191 kernel.theorem.unproved
done

check_case satadd 30 kernel.theorem.unproved
for name in PlanSatAppendCorrespondence PlanSatChildBeforeParent; do
  check_case "$name" 0 subset.source.unsupported_or_inconsistent
  check_case "try-$name" 30 kernel.theorem.unproved
done
check_case satsteps 34 '' satops Endpoints Step CopyBack Last NewBit
for c in wrongend wrongstep anycopy oldlast anybit; do check_case "$c" 34 kernel.theorem.unproved; done
check_case shared 3 '' shared Same
for c in binders spelling complement; do check_case "$c" 3 kernel.theorem.unproved; done
