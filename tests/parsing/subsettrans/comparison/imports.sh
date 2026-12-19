#!/usr/bin/env bash
# Called by proof-checks.sh in the fresh comparison build.
set -euo pipefail
shopt -u nocasematch

# Only --source-143 expands to a third argument in proof-checks.sh.
[[ $# = 2 || ( $# = 3 && $2 = --source-140 && $3 = --values ) ]] || exit 2
[[ -n $1 ]] || exit 2
case "$2" in
  --pilot-original) suite=original ;;
  --pilot-functors) suite=functors ;;
  --imports|--imports-131) suite=imports ;;
  --proofs-140|--source-140) suite=source ;;
  --pilot-142|--pilot-148) suite=pilot ;;
  --cuts-148|--cuts-149) suite=cuts ;;
  --tables-149) suite=tables ;;
  --scan-149) suite=scan ;;
  --inputs-153) suite=inputs ;;
  --fields-154) suite=fields ;;
  --loops-155) suite=loops ;;
  --matches-157) suite=matches.sh ;;
  --projections-157) suite=projections ;;
  --hit-158) suite=hit.sh ;;
  --pilot-openrow-158) suite=openrow.sh ;;
  --pilot-offsets-158) suite=offsets.sh ;;
  --pilot-assertion-160|--pilot-transfer-160|--pilot-assignment|\
  --pilot-binding|--pilot-groups|--pilot-classification|--pilot-nat-add|--pilot-115) suite=application.sh ;;
  --pilot-individual-lemmas) suite=individual-lemmas.sh ;;
  --pilot-coordinates) suite=coordinates.sh ;;
  --pilot-pc-length) suite=pc-length.sh ;;
  --pilot-pc-get) suite=pc-get ;;
  --pilot-pc-get-last-index) suite=pc-get-last-index.sh ;;
  --pilot-pc-get-last-index-at-length) suite=pc-get-last-index-at-length.sh ;;
  --pilot-pc-concat) suite=pc-concat.sh ;;
  *) exit 2 ;;
esac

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
if [[ $suite != imports ]]; then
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

if [[ $suite = functors ]]; then
  exec python3 -B "$P/comparison/functors.py" "$W"
fi
if [[ $suite = original ]]; then
  python3 "$P/comparison/original.py" "$W"
  suite=application.sh
fi
if [[ $suite = pc-get ]]; then
  exec bash "$P/comparison/pc-get.sh" "$W"
fi

# Keep the complete authored modules. The short client removes only
# unrelated fixtures and open claims after the target.
if [[ $suite = imports || $suite = source ]]; then cp -r formal "$D/"; fi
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

# The selector above names scripts that run directly in the unit package.
if [[ $suite = *.sh ]]; then
  source "$root/$P/comparison/$suite"
  exit 0
fi

if [[ $suite = projections ]]; then
  # Replay the original checkpoint and reference count on #100.
  mkdir "$W/history"
  git -C "$root" archive 57ead5d2d1e9c0a4fbda84a817226716aeb96534 formal "$P" | tar -xC "$W/history"
  root="$W/history"
  source "$root/$P/comparison/projections.sh"
  exit 0
fi

if [[ $suite = loops ]]; then
  mkdir "$W/history"
  git -C "$root" archive 3c171b3bf525c85c5eae1a1aba54f3d5e05abe41 formal "$P" | tar -xC "$W/history"
  replay="$root/$P/comparison/loops.sh"
  root="$W/history"
  source "$replay"
  exit 0
fi

# Those transcripts predate the new imports, contracts and proof blocks.
if [[ $suite = fields || $suite = pilot ]]; then
  mkdir "$W/history"
  git -C "$root" archive 82b1a6057670cb3a5f87285f550f2aabad5223db formal "$P" | tar -xC "$W/history"
  root="$W/history"
fi

if [[ $suite = fields ]]; then
  source "$root/$P/comparison/fields.sh"
  exit 0
fi

# The earlier processors require their original scan and extensionality
# proofs. Keep their transcript checks and mutations on those exact inputs.
if [[ $suite = inputs || $suite = scan ]]; then
  old=0c58bb9a0abbaecb6578fff2390e4731e6d5ab42
  mkdir "$W/history"
  git -C "$root" archive "$old" formal "$P" | tar -xC "$W/history"
  root="$W/history"
fi

if [[ $suite = inputs ]]; then
  source "$root/$P/comparison/inputs.sh"
  exit 0
fi

if [[ $suite = cuts ]]; then
  # The provider must be inside this scratch workspace for the snapshot
  # recheck. Keep its original sources and compare both manifest editions.
  format=indexed
  cp -r "$W/processor/tests/fixtures/x-data/foundation" base
  cmp base/src/relations.miz "$W/relations"
  printf '\n[dependencies]\nevo_foundation = { path = "base" }\n' >> Cargo.toml
  cargo generate-lockfile --offline
  mkdir src/fol
  cp "$root/formal/fol/syntax.miz" src/fol/
  cp -r "$root/formal/foundation" src/
  cp "$root/$P/comparison/witnesses.miz" src/
  {
    echo 'import evo_foundation.relations, formal.fol.syntax;'
    sed -n '/^theorem Restrict:/,$p' src/witnesses.miz
  } > src/cut.miz
  probe edition-cut imported cut 'load: incompatible source edition'
  probe edition-full imported witnesses 'load: incompatible source edition'
  sed -i 's/edition = "2025"/edition = "2026"/' base/Cargo.toml
  probe linked-full imported witnesses subset.source.unsupported_or_inconsistent 'loaded witnesses'
  probe linked-cut imported cut success 06e740e0d6c261390665db724ddba92056cacb186dfb187cbe12080e74b53147
  sed 's/i in m \& p =/x in m \& p =/' src/cut.miz > src/wrongcut.miz
  probe linked-wrong imported wrongcut kernel.theorem.unproved 'loaded wrongcut' 'collected 84'

  # Separate the exact row clause from formation of the new sequence.
  {
    head -1 src/cut.miz
    cat <<'MIZ'
theorem Keep:
  for R, m being set holds ex P being set st
    P = set_intersection(R, cartesian_product(m, graph_range(R))) &
    (for i, x being set st i in m holds (fol_value(P, i, x) iff fol_value(R, i, x)))
proof
  let R, m be set;
  take set_intersection(R, cartesian_product(m, graph_range(R)));
  thus thesis by FolValueDef, FolPairDef, SetIntersectionDef, CartesianProductDef,
    GraphRangeDef, OrderedPairDef, UnorderedPairDef;
end;
MIZ
  } > src/keep.miz
  probe linked-keep imported keep success 49fd3c27a1ab8a6a1998677de0c0648a820a5d0f56c5e5e64204b4fa410e191c
  sed 's/ st i in m holds/ holds/' src/keep.miz > src/allrows.miz
  probe linked-tail imported allrows kernel.theorem.unproved 'loaded allrows' 'collected 84'
  { head -1 src/cut.miz; sed -n '/^theorem PlanSequencePrefix:/,$p' "$W/prefixcut"; } > src/prefix.miz
  sed 's/PlanSequencePrefix/CutGraph/
    /ex P being set st fol_sequence(P, m)/{
      s/fol_sequence(P, m) \&/P = set_intersection(R, cartesian_product(m, graph_range(R))) \& fol_graph(P, m)/
      n
      d
    }' src/prefix.miz > src/graphcut.miz
  if [[ $2 = --cuts-148 ]]; then
    probe linked-graph imported graphcut kernel.theorem.unproved 'loaded graphcut' 'collected 84'
    probe linked-prefix imported prefix kernel.theorem.unproved 'loaded prefix' 'collected 84'
    exit 0
  fi
  probe linked-graph imported graphcut success 58e40ce7cfe3485a413f9df078c4c9e0dc9cdf17aa57f3e226c6a196e3ae1235
  probe linked-prefix imported prefix success 5b208d00a78ae95bc45ef839d80b2dc1ec7dda2235710a6db2a90a1ce6335d5c
  # The old domain admits excess rows. Cutting values by range(m) can
  # lose a required row. The third edit keeps m in n and replaces
  # equality with n in m, admitting longer prefixes.
  sed 's/cartesian_product(m,/cartesian_product(n,/' src/prefix.miz > src/fullgraph.miz
  sed 's/graph_range(R)/graph_range(m)/' src/prefix.miz > src/shortgraph.miz
  sed 's/m in n or m = n/m in n or n in m/g' src/prefix.miz > src/reverse.miz
  sed 's/FolTransitiveDef, //' src/prefix.miz > src/unbounded.miz
  for name in fullgraph shortgraph reverse unbounded; do
    probe "linked-$name" imported "$name" kernel.theorem.unproved "loaded $name" 'collected 84'
  done

  # Vary only the input graph law. Keep the output sequence, row clause
  # and every imported definition intact, even in the two negative cases.
  {
    head -1 src/prefix.miz
    printf 'definition\n  let R, A be set;\n'
    sed -n '/^  pred FolGraphDef:/,/^end;/p' src/fol/syntax.miz |
      sed 's/FolGraphDef/GivenGraphDef/; s/fol_graph/given_graph/'
    tail -n +2 src/prefix.miz |
      sed 's/fol_sequence(R, n)/fol_natural(n) \& given_graph(R, n)/g; s/by Input,/by Input, GivenGraphDef,/'
  } > src/exactgraph.miz
  sed '/(ex y being set st fol_value(R, x, y)) \&/d' src/exactgraph.miz > src/norow.miz
  sed '/(ex y being set st fol_value(R, x, y)) \&/s/) \&$/));/
    /(for y, z being set st fol_value(R, x, y)/,+1d' src/exactgraph.miz > src/tworows.miz
  probe linked-exactgraph imported exactgraph success d6f53a11a5dc4164701db01d4ae9c0f0054f4311372afab6bdfa2199f259d823
  for name in norow tworows; do
    probe "linked-$name" imported "$name" kernel.theorem.unproved "loaded $name" 'collected 85'
  done

  # Separate real package at Base #4. Only the client changes its import.
  mkdir "$W/official" "$W/real"
  git -C "${BASE:?set BASE to the mizar-evo-base repository}" archive e8b18b28620e8864d9b3e2708c38e61d24ae0771 |
    tar -xC "$W/official"
  sed '/^\[dependencies\]/,$d' Cargo.toml > "$W/real/Cargo.toml"
  cd "$W/real"
  printf '[dependencies]\nbase = { path = "../official/foundation" }\n' >> Cargo.toml
  mkdir -p src/fol
  touch src/lib.rs
  cp "$root/formal/fol/syntax.miz" src/fol/
  sed 's/evo_foundation.relations/base.relations/' "$D/cut.miz" > src/cut.miz
  cargo generate-lockfile --offline
  probe official-cut imported cut 'load: path.UnknownModule'

  # The complete prefix client changes only the package name. Isolate
  # module resolution with the same theorem and a known Base import.
  sed 's/evo_foundation.relations/base.relations/' "$D/prefix.miz" > src/prefix.miz
  probe official-prefix imported prefix 'load: path.UnknownModule'
  printf 'import base.relations;\ntheorem Refl: for x being set holds x = x;\n' > src/test.miz
  cp src/test.miz "$W/official-module.miz"
  probe official-module imported test 'load: path.UnknownModule'
  sed -i 's/base.relations/base.subset/' src/test.miz
  probe official-subset imported test success 08092b440911e2f64d8376ae78db78d652ba7908fe2891c574fe1cb9597ea7f3

  # Comparison only. In a separate copy keep Base #4's package identity
  # and manifests. Take five definitions verbatim from the preserved X-REL.
  cp -r "$W/official" "$W/minimal"
  sed -i 's/official/minimal/' Cargo.toml
  git -C "$BASE" show 92133a5f69dbb8c5c1ccfcdd359ab6754eb3d04c:foundation/src/relations.miz > "$W/preserved"
  cmp "$W/preserved" "$W/relations"
  sed -n '15,16p;21,25p;27,44p;68,69p;73,76p' "$W/preserved" > "$W/minimal/foundation/src/relations.miz"
  (cd "$W" && echo '2ccec4aa046dedb0b3b47b67d0a38837c4a8694687466b7fef136a72fc0031ae  minimal/foundation/src/relations.miz' | sha256sum -c -)
  cargo generate-lockfile --offline
  probe scratch-prefix imported prefix success b19d386d118d151b89ff6c07fe960c6569f90240112b4165cca80e395b710325
  for name in GraphRangeDef CartesianProductDef SetIntersectionDef OrderedPairDef UnorderedPairDef; do
    sed "s/$name, *//;s/, $name;/;/" src/prefix.miz > src/lost.miz
    if grep -Fq "$name" src/lost.miz; then exit 1; fi
    cp src/lost.miz "$W/omit-$name.miz"
    probe "omit-$name" imported lost kernel.theorem.unproved 'loaded lost' 'collected 66'
  done
  exit 0
fi

if [[ $suite = scan ]]; then
  format=indexed
  (cd "$root" && cp --parents "$P"/{rows,tables,scan,occurrences}.miz "$D/")
  (cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz \
    source/syntax.miz "$D/")
  for entry in scan occurrences; do
    mod="tests.parsing.subsettrans.$entry"
    path="$P/$entry.miz"
    if [[ $entry = scan ]]; then
      count=66
      probe scan imported "$mod" success 9ebeb1aea6fc94443bc0aac3b4afaefe53eef7e71168c20bf971a95c2d2645d4
      sed '/^import /d' src/fol/syntax.miz "src/$path" > src/sample.miz
      probe local-scan direct sample success 29c2daf882b4745d84f7e2450869e6d6e869ffe1c09ecc14266488d46f91ac4f
      cases=(initial skip repeat overwrite group outside sentinel)
    else
      count=231
      probe occurrences imported "$mod" success fd81205ef0a330a4635cf826e3d22f788d64925d9ffbffd19ac4d783dec4ee55
      sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz \
        src/source/syntax.miz "src/$P"/{rows,tables,occurrences}.miz > src/sample.miz
      probe local-occurrences direct sample success 95be15965c0ea4bb76e0356aec5d701d2c7b6a6ccaa264732047bba2b17bad4e
      cases=(missing-pair tag rival junk disagree arbitrary-family ext empty-domain copy stored admitted longer)
    fi
    for id in "${cases[@]}"; do
      case "$id" in
        initial) edit='/^theorem PilotScanStart:/,/^  by /s/w, fol_zero)/w, w)/' ;;
        skip) edit='/^theorem PilotScanStep:/,/^end;/s/(h = i implies e <> k) \& //g' ;;
        repeat) edit='/^theorem PilotScanStep:/,/^end;/s/ \& not j in j//g' ;;
        overwrite) edit='s/i, b, w, r))/i, b, w, w))/' ;;
        group) edit='/^theorem PilotGroupStep:/,/^end;/s/ \& (h = i implies e in j)//g' ;;
        outside) edit='s/ \& h in n \& w <>/ \& w <>/' ;;
        sentinel) edit='s/ \& w <> fol_zero$//' ;;
        missing-pair) edit='/^  pred PilotPoolDef:/,/^end;/s/ \& (fol_value A, i, fol_zero)//' ;;
        tag) edit='/^theorem PilotConstruct:/,/^end;/s/src_object <> src_notation \& //g' ;;
        rival) edit='/^  pred PilotSharedDef:/,/^end;/s/o, s, y);/o, s, x);/' ;;
        junk) edit='s/iff p in C \& p in A \&/iff p in C or p in A \&/' ;;
        disagree) edit='/^  pred PilotAgreeDef:/,/^end;/s/holds x = y;/holds x <> y;/' ;;
        arbitrary-family) edit='/^  pred PilotTablesDef:/,/^end;/s/(pilot_fits R, A, n)/(fol_sequence R, n)/' ;;
        ext) edit='/^theorem PilotFitsFamily:/,/^proof$/s/((pilot_ext n) implies (pilot_family B, n))/(pilot_family B, n)/' ;;
        empty-domain) edit='/^theorem PilotFitsStart:/,/^  by /s/ st (fol_natural fol_zero)//' ;;
        copy) edit='/^  pred PilotCopyDef:/,/^end;/s/pilot_allowed T, R/pilot_allowed T, T/' ;;
        stored) edit='/^theorem PilotFitsStep:/,$s/ \& (fol_value T, n, x) \&/ \&/g' ;;
        admitted) edit='/^theorem PilotFitsStep:/,$s/ \& (fol_value A, n, x) \&/ \&/g' ;;
        longer) edit='/^  pred PilotNextDef:/,/^end;/s/i in n or i = n/i in m or i = n/' ;;
        *) exit 2 ;;
      esac
      sed "$edit" "$root/$path" > "$W/$id.miz"
      if cmp -s "$W/$id.miz" "$root/$path"; then echo "unchanged $id" >&2; exit 1; fi
      cp "$W/$id.miz" "src/$path"
      probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" "collected $count"
    done
    cp "$root/$path" "src/$path"
  done
  exit 0
fi

if [[ $suite = tables ]]; then
  format=indexed
  # Same paths and dependency closure as the #148 pilot.
  (cd "$root" && cp --parents "$P/rows.miz" "$D/")
  (cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz \
    source/syntax.miz "$D/")
  mod=tests.parsing.subsettrans.tables
  git -C "$root" show 0fec839a4d9e8377b654b888cd735840de3d777a:"$P/tables.miz" > "$W/original-tables"
  for id in tables past anytag swap serial zero index unique refusal; do
    case "$id" in
      tables) edit='' ;;
      past) edit='/^theorem PilotSlotTotal:/,/^  by /s/ \& i in n holds/ holds/' ;;
      anytag) edit='/^theorem PilotBindingExists:/,/^end;/s/k = src_notation/k = k/g' ;;
      swap) edit='/^theorem PilotSelectedRow:/,/^end;/s/src_seq3(g, a, t)/src_seq3(a, g, t)/' ;;
      serial) edit='/^theorem PilotSelectedRow:/,/^end;/s/p = s/p = o/g' ;;
      zero) edit='s/take {fol_pair(fol_zero, src_seq3(g, a, t)),/take {fol_pair(fol_one, src_seq3(g, a, t)),/' ;;
      index) edit='/^theorem PilotRealized:/,$s/ \& i in n \&/ \&/' ;;
      unique) edit='/^theorem PilotRealized:/,$s/(a in A implies a = u)/(a in A implies a = a)/' ;;
      refusal) edit='/^theorem PilotRealized:/,$s/a = fol_zero \& not u in A/a = fol_zero/' ;;
    esac
    sed "$edit" "$W/original-tables" > "$W/$id"
    cp "$W/$id" "src/$P/tables.miz"
    if [[ $id = tables ]]; then
      probe tables imported "$mod" success 4e455b94867fca854058570a4c6cdff1fb8527d52d0809a854de3be1436a099e
      sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz \
        src/source/syntax.miz "src/$P"/{rows,tables}.miz > src/sample.miz
      probe local-tables direct sample success 1d6e4decc1d3dc65f57480fb3ef417afb5f0f838246417bfc563958862cf07d9
    else
      probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" 'collected 203'
    fi
  done

  # #149 checked the 214-item #94 tables before the later write and binding lemmas.
  git -C "$root" show 04060a5d1d205f30448d84a6ad4157a7b0169b23:"$P/tables.miz" > "$W/expanded-tables"
  for id in expanded absent-row ambiguity old-hit two-hits stale-key occupied family no-exclusion partial-call wrong-client; do
    case "$id" in
      expanded) edit='' ;;
      absent-row) edit='/^theorem PilotNodeChoices:/,/^end;/s/take fol_zero;/take z;/' ;;
      ambiguity) edit='/^theorem PilotNodeUnique:/,/^  holds /s/src_object <> src_notation \&//' ;;
      old-hit) edit='/^theorem PilotFirstHit:/,/^end;/s/not x in H \& //g' ;;
      two-hits) edit='/^theorem PilotFirstHit:/,/^end;/s/(pilot_only H, x) \& //g' ;;
      stale-key) edit='/^theorem PilotAppendStep:/,/^  by /s/(fol_value T, n, r)/(fol_value S, n, r)/' ;;
      occupied) edit='/^theorem PilotCall:/,/^end;/s/i in n \& //g' ;;
      family) edit='/^  pred PilotFamilyDef:/,/^end;/s/holds u = v/holds u = u/' ;;
      no-exclusion) edit='/^theorem PilotCall:/,/^end;/s/a = fol_zero \& (pilot_absent A)/a = fol_zero/g' ;;
      partial-call) edit='/^theorem PilotBothCalls:/,$s/b = fol_zero \& p = fol_zero/b = fol_zero \& p = a/' ;;
      wrong-client) edit='/^theorem PilotBothCalls:/,$s/p = a \& q = b/p = a \& q = a/' ;;
    esac
    sed "$edit" "$W/expanded-tables" > "$W/$id"
    cp "$W/$id" "src/$P/tables.miz"
    if [[ $id = expanded ]]; then
      probe expanded imported "$mod" success c82f5a7683e93e0adf2e2d01527306f2dfae6b1b9ebe3771e89c5636db46f3bb
      sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz \
        src/source/syntax.miz "src/$P"/{rows,tables}.miz > src/sample.miz
      probe local-expanded direct sample success e0b608f3844c7a2912317409b9d79c54d681caf8cb7c6e6fd1377b189670925a
    else
      probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" 'collected 214'
    fi
  done
  cp "$W/expanded" "src/$P/tables.miz"

  # Use the original module layout for the existing Foundation examples.
  cp -r "$root/formal" src/
  mod=formal.foundation.examples
  probe full-maps imported "$mod" subset.source.unsupported_or_inconsistent "loaded $mod"
  sed '/^theorem EmptySequence:/,$d' "$root/formal/foundation/examples.miz" > "$W/maps"
  for id in maps junk extra missing witness; do
    case "$id" in
      maps) edit='' ;;
      junk) edit='/^theorem JunkMapInvalid:/,/^end;/s/lib_map({fol_zero}, fol_zero)/lib_map(fol_zero, fol_zero)/g' ;;
      extra) edit='/^theorem ExtraMapEntryInvalid:/,/^end;/s/lib_map(lib_singleton_sequence(fol_one), fol_zero)/lib_map(lib_singleton_sequence(fol_one), {fol_zero})/g' ;;
      missing) edit='/^theorem MissingMapEntryInvalid:/,/^end;/s/lib_map(fol_zero, {fol_zero})/lib_map(fol_zero, fol_zero)/g' ;;
      witness) edit='/^theorem ExtraMapEntryInvalid:/,/^end;/s/take {fol_pair(fol_zero, fol_one)};/take {fol_pair(fol_one, fol_zero)};/' ;;
    esac
    sed "$edit" "$W/maps" > src/formal/foundation/examples.miz
    if [[ $id = maps ]]; then
      probe maps imported "$mod" success 286d9bb211f63c8c5f9aba4ab8e084fabb25a52dc0857ee88c0d8ec1245eac50
      sed '/^import /d' src/formal/fol/syntax.miz src/formal/foundation/{integers,collections,data,examples}.miz > src/sample.miz
      probe local-maps direct sample success 14dac7554143033e7f2525e204c0424e798da19a6d6a959ad9e016de7849d5c6
    else
      cp src/formal/foundation/examples.miz "$W/$id"
      probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" 'collected 116'
    fi
  done

  # No Base imports. Compare the exact original goal with its proved form.
  mod=formal.foundation.collection_lemmas
  path=formal/foundation/collection_lemmas.miz
  probe full-prefix imported "$mod" subset.source.unsupported_or_inconsistent "loaded $mod"
  # Use the #149 entry boundary, before the three in-place proofs.
  git -C "$root" show 57ead5d2d1e9c0a4fbda84a817226716aeb96534:"$path" |
    sed '/^open theorem /,$d' > "$W/prefix"
  git -C "$root" show 0fec839a4d9e8377b654b888cd735840de3d777a:"$path" |
    sed -n '/^open theorem PlanSequencePrefix:/,/^proof$/{s/^open //;p;}' > "$W/statement"
  test -s "$W/statement"
  sed -n '/^theorem PlanSequencePrefix:/,/^proof$/p' "$W/prefix" | cmp - "$W/statement"
  for id in prefix domain longer key coordinate premise; do
    case "$id" in
      prefix) edit='' ;;
      domain) edit='s/take lib_prefix_rows(R, m)/take lib_prefix_rows(R, n)/' ;;
      longer) edit='s/(m in n or m = n)/(m in n or n in m)/g' ;;
      key) edit='s/ex i being set st i in m/ex i being set st i in R/' ;;
      coordinate) edit='s/take b;/take a;/' ;;
      premise) edit='s/Rows, Input, FolSequenceDef/Rows, FolSequenceDef/' ;;
    esac
    sed "$edit" "$W/prefix" > "src/$path"
    if [[ $id = prefix ]]; then
      probe prefix imported "$mod" success d81a90b76565041dfc6608b747b929cf10058bef3b9fc10dbcdd08d696d88edd
      sed '/^import /d' src/formal/fol/syntax.miz src/formal/foundation/{integers,collections}.miz \
        "src/$path" > src/sample.miz
      probe local-prefix direct sample success 38c58cf7f64e7af9afaa850d0a1fa23075050610c35f02564d2cb4b9bce41c8c
    else
      cp "src/$path" "$W/$id"
      probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" 'collected 100'
    fi
  done
  exit 0
fi

if [[ $suite = pilot ]]; then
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
    elif [[ $2 = --pilot-148 ]]; then
      probe prefix-calls refs "$mod.calls" success 9beb12b86157a1ac1665f559d048145ecad374132a3564a873c979d28246d051
      probe prefix-load refs "$mod.singleton" success 284b2fa68ad50b1f8dfb68e9b01cc3f46819165714ac2dd2bfabb08efe62bebb
    else
      probe prefix-calls refs "$mod.calls" 'references: name.unresolved: pc_concat'
      probe prefix-load refs "$mod.singleton" 'references: name.unresolved: src_seq1'
    fi
  done
  cp "$W/full" "$entry"
  (cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,rows,terms,reference,check,laws}.miz "$D/")
  cli pair
  if [[ $2 = --pilot-148 ]]; then
    for name in whole terms reference check; do
      probe "$name" refs "$mod.$name" 'references: name.unsupported-signature'
    done
  else
    probe whole refs "$mod.whole" 'references: name.unresolved: pilot_start'
    probe terms refs "$mod.terms" 'references: name.unresolved: pilot_child'
    probe reference refs "$mod.reference" 'references: name.unresolved: fol_atom'
    probe checker refs "$mod.check" 'references: name.unresolved: src_seq3'
  fi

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
  if [[ $2 = --pilot-148 ]]; then
    probe call refs call success 4e932c6e2d9aed873c63d2ae99f24b1ec9922ec2a8f69165854247e3d092e60b
    # The same call imports an Algorithm. Test resolution and local types separately.
    echo 'definition let x be set; algorithm my_id(x) -> set ensures result = x do return x; end; end;' > src/identity.miz
    probe algorithm refs call success 4e932c6e2d9aed873c63d2ae99f24b1ec9922ec2a8f69165854247e3d092e60b
    sed 's/my_id(a)/my_id(a, a)/' src/call.miz > src/extra.miz
    probe extra refs extra 'references: checker.arity'
    sed 's/my_id(a)/lost(a)/' src/call.miz > src/lost.miz
    probe lost refs lost 'references: name.unresolved: lost'
    sed 's/ set/ object/g' src/identity.miz > src/object_id.miz
    probe object-id types object_id.miz success 39ea27f5716f085e6039a31782c53d97f8c36473827a9be35dff2f2d936553a1
    probe set-id types identity.miz 'types: algorithms.unsupported_source_types' 'collected Algorithms: ["my_id"]'
    {
      echo 'definition struct Leaf where field payload -> set; end; end;'
      sed 's/ set/ Leaf/g' src/identity.miz
    } > src/record.miz
    sed 's/\.identity/.record/; s/ set/ Leaf/g' src/call.miz > src/record_call.miz
    { cat src/record.miz; tail -n +2 src/record_call.miz; } > src/record_local.miz
    probe record-local refs record_local 'references: name.unsupported-signature'
    probe record-call refs record_call 'references: checker.unsupported-application'
  else
    probe call refs call 'references: name.unresolved: my_id'
  fi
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
  if [[ $2 = --pilot-148 ]]; then
    # Check the full entry and dependencies for each mutation.
    # Also check the original under the separate local policy facade.
    path="src/$P/rows.miz"
    for id in rows untagged missed invented provider client partial empty absent; do
      case "$id" in
        rows) edit='' ;;
        untagged) edit='s/ src_object <> src_notation \&$//' ;;
        missed) edit='/^theorem PilotTableCoverage:/,/;$/s/iff x in M/implies x in M/' ;;
        invented) edit='/^theorem PilotPending:/,/;$/s/m = fol_one iff x in M/x in M implies m = fol_one/' ;;
        provider) edit='/^    ((m = fol_one \& a in A/s/p = a \& q = b/p = a/' ;;
        client) edit='/^    ((m = fol_one \& a in A/s/p = a \& q = b/q = b/' ;;
        partial) edit='/^theorem PilotNoPartialTables:/,/;$/s/or (p = fol_zero \& q = fol_zero)/or p = fol_zero/' ;;
        empty) edit='s/take {fol_pair(fol_zero, r)};/take {};/' ;;
        absent) edit='s/(fol_value R, i, v)/not (fol_value R, i, v)/' ;;
      esac
      sed "$edit" "$root/$P/rows.miz" > "$W/$id"
      cp "$W/$id" "$path"
      if [[ $id = rows ]]; then
        probe rows imported "$mod.rows" success 5652aaa3b21cd3de1c5f5669f7f46fd5e71b25cd20f6af1d51091445b2ac1f3a
        sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz \
          src/source/syntax.miz "$path" > "$W/local-rows"
        cp "$W/local-rows" src/sample.miz
        probe local-rows direct sample success 4a90e761aeba889678f33a566593bb12e01052f2ca4d57cea3cb2488b3cc0ad2
      else
        probe "$id" imported "$mod.rows" kernel.theorem.unproved "loaded $mod.rows" 'collected 198'
      fi
    done
    cp "$W/rows" "$path"

    # The lexical probe expects formal/ below src/. It cannot supply
    # imported types. Keep this layout out of the public module probe.
    mkdir -p "$W/single/src"
    cp -r "$root"/{formal,tests} "$W/single/src/"
    cd "$W/single"
    cp "$W/prefix" "src/$P/prefix.miz"
    # Keep the exact SymbolId order emitted by types.rs (#148 env.rs:663).
    while read -r name algorithms; do
      probe "type-$name" types "$P/$name.miz" 'types: algorithms.unsupported_source_types' \
        "collected Algorithms: $algorithms"
    done <<'CASES'
singleton ["pilot_read_after_append"]
prefix ["pilot_read_after_append"]
calls ["pilot_read_cases"]
whole ["pilot_provider", "pilot_client", "pilot_pair"]
terms ["pilot_reference_terms", "pilot_terms"]
reference ["pilot_reference"]
check ["pilot_check"]
CASES
  fi
  exit 0
fi

if [[ $suite = source ]]; then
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
      # Preserve the #143 prefixes through NaturalIntegerInclusion and
      # LibPrefixAtZero, including the original file header.
      local source="$root/$path"
      if [[ $module = formal.foundation.collection_lemmas ]]; then
        source="$W/original-lemmas"
        git -C "$root" show 0fec839a4d9e8377b654b888cd735840de3d777a:"$path" > "$source"
      fi
      sed '/^open theorem /,$d; /^:: For an empty domain/,$d' "$source" | sed "$edit" > "$W/$id"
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
  linked sprefix "$S" '' success 1f591550da794eae1a1e684d3f1e10490d13fc865e98516cc504360c953fcccc
  unproved snatural "$S" 's/st not /st /' 198
  unproved swrong "$S" 's/^  by SrcSliceDef;/  by SrcUnitDef;/' 198
  linked smissing "$S" 's/^  by SrcSliceDef;/  by MissingDef;/' checker.definition.citation "loaded $S"
  # Change the input in both the goal and the local projection.
  unproved seof "$S" '/^theorem SrcReversedSliceInvalid:/,/^end;/ {
    s/fol_one, fol_one, fol_zero, fol_zero)/fol_one, fol_one, fol_one, fol_zero)/
    s/fol_one in fol_zero or fol_one = fol_zero/fol_one in fol_one or fol_one = fol_one/
  }' 198
  unproved splain "$S" '/^theorem SrcExtraDetailInvalid:/,/^end;/ {
    s/src_seq1(fol_zero), fol_zero, fol_one)/src_seq1(fol_zero), fol_zero, fol_zero)/
    s/implies fol_one = fol_zero)/implies fol_zero = fol_zero)/
  }' 198
  unproved sempty "$S" '/^theorem SrcExtraDetailInvalid:/,/^end;/s/take {fol_zero};/take {};/' 198
  unproved snoone "$S" '/^theorem SrcReversedSliceInvalid:/,/^end;/s/ by FolOneDef;/;/' 198
  unproved snozero "$S" 's/by Detail, IfEqual, FolZeroDef;/by Detail, IfEqual;/' 198
  unproved snoorder "$S" 's/thus thesis by SrcSliceDef;/thus thesis;/' 198
  unproved snodetail "$S" 's/thus thesis by SrcCoreShapeDef;/thus thesis;/' 198
  linked sbadlabel "$S" 's/by SrcCoreShapeDef;/by MissingDef;/' checker.definition.citation "loaded $S"

  # Restore the exact one-byte Code token in the goal and both proof uses.
  token='src_seq1(src_token(src_span(src_example_id, fol_zero, fol_one), src_code, src_seq1(fol_zero)))'
  unproved scode "$S" "/^theorem SrcMissingTokenInvalid:/,\$s/src_tokens(fol_zero,/src_tokens($token,/" 198
  unproved snorange "$S" '/^theorem SrcMissingTokenInvalid:/,$s/, SrcTokenRangeDef,/,/' 198
  unproved snorow "$S" '/^theorem SrcMissingTokenInvalid:/,$s/SrcTokenAtDef, //' 198
  unproved snovalue "$S" '/^theorem SrcMissingTokenInvalid:/,$s/FolValueDef, //' 198

  unproved anylengthtokens "$S" '/^theorem SrcEmptyTokenTable:/,/^  by /s/n = fol_zero \& //' 198
  unproved anybytes "$S" '/^theorem SrcEmptyTokenTable:/,/^  by /s/lib_byte_sequence(S, n) \& //' 198
  unproved anyid "$S" '/^theorem SrcEmptyTokenTable:/,/^  by /s/ \& src_identity(id)//' 198

  # Same clients and controls, now as a single module with local IDs.
  # Do not count this second check as an additional closed declaration.
  cat src/formal/fol/syntax.miz > "$W/prelude"
  sed '/^import /d' src/formal/foundation/{integers,collections,data}.miz \
    src/formal/source/syntax.miz >> "$W/prelude"
  for id in sprefix seof splain sempty snoone snozero snoorder snodetail sbadlabel \
    scode snorange snorow snovalue anylengthtokens anybytes anyid; do
    { cat "$W/prelude"; sed '/^import /d' "$W/$id"; } > "$W/local-$id"
    cp "$W/local-$id" src/sample.miz
    case $id in
      sprefix) probe local-sprefix direct sample success 9640c362369b51a433a6260504ec3ac2540d9ddc7ad08045b96242741299a815 ;;
      sbadlabel) probe local-sbadlabel direct sample checker.definition.citation ;;
      *) probe "local-$id" direct sample kernel.theorem.unproved 'collected 198' ;;
    esac
  done
  # Freeze the earlier comparison immediately after ReplaceOutOfRangeInvalid.
  old='/^:: Name the existential branch/,$d'
  linked fprefix "$F" "$old" success c69bd026af73e0983ea82fb4ff62ee352aa4182ff7ae6cd417cbd4583314447e
  unproved fpositive "$F" "$old;s/  not (lib_replace/  (lib_replace/" 109
  unproved fnozero "$F" "$old;s/LibReplaceDef, FolZeroDef/LibReplaceDef/" 109
  unproved fnoreplace "$F" "$old;s/LibReplaceDef, FolZeroDef/FolZeroDef/" 109
  # The complete new prefix includes two predicate definitions and two
  # existing claims. Keep the old 109-row comparison above reproducible.
  if [[ ${3-} = --values ]]; then
    grep -Fxq ed81b37db0f9940f39bac594e9447489661e2da9 "$W/processor.rev"
    linked values "$F" '' success 8f3e57dacb87ff87c385ca62f0d799581bdb3bc001fd5d3df5fd33e79fe4b7b4
    unproved nooption "$F" '/^theorem OptionAndResult:/,/^proof$/s/lib_some(fol_zero), {fol_zero}/lib_some(fol_zero), fol_zero/' 113
    unproved badok "$F" '/^theorem OptionAndResult:/,/^proof$/s/lib_ok(fol_zero), {fol_zero}, fol_zero/lib_ok(fol_zero), fol_zero, {fol_zero}/' 113
    unproved baderr "$F" '/^theorem OptionAndResult:/,/^proof$/s/lib_err(fol_one), fol_zero, {fol_one}/lib_err(fol_one), {fol_one}, fol_zero/' 113
    unproved badtake "$F" '/^  Present:/,/^  end;/s/take fol_zero;/take fol_one;/' 113
    unproved nochoice "$F" 's/by Payload, Choice,/by Payload,/' 113
    unproved wrongsign "$F" 's/lib_positive(n) = n/lib_negative(n) = n/' 113
    unproved badzero "$F" '/^  Zero:/,/^  end;/s/take n;/take fol_one;/' 113
    unproved badmagnitude "$F" '/^    Magnitude:/,/^    end;/s/take n;/take fol_zero;/' 113
    unproved noguard "$F" '/^  pred LibNegativeCodeDef:/{n;s/k <> fol_zero \& //;}' 113
    unproved omitother "$F" 's/by Included, Zero, Other,/by Included, Zero,/' 113
    # The private prefix constructor contributes no imported definition.
    cat src/formal/fol/syntax.miz > "$W/lib"
    sed '/^import /d' src/formal/foundation/{integers,collections,data}.miz >> "$W/lib"
    for id in values nooption badok baderr badtake nochoice wrongsign badzero badmagnitude noguard omitother; do
      { cat "$W/lib"; sed '/^import /d' "$W/$id"; } > "$W/local-$id"
      cp "$W/local-$id" src/sample.miz
      if [[ $id = values ]]; then
        probe local-values direct sample success 939e8482c51d221e3296288c968f3682fdbb49380afba9e303444eb7b5dc4018
      else
        probe "local-$id" direct sample kernel.theorem.unproved 'collected 113'
      fi
    done
    (cd "$W" && sha256sum -c - <<'HASHES'
7bf56939f8d6cee38e729881889cab7b912cda7ecceffcb17a44343ffe6ccd70  values
14d93d979d9734bdea29a099c2b4a7b99a25f54701fef0bb5c3993c58e023552  local-values
HASHES
    )

    # One standalone input per file. Widen, both and specialize are valid
    # but unproved. Different and guarded have concrete counterexamples.
    while read -r id text; do
      echo "$text" > "$W/$id"
      cp "$W/$id" src/sample.miz
      case $id in
        same|atom) probe "$id" direct sample success ba432cf1c907b78291adcd1bef02d5580c6019f4b435627103aebcd27cf86850 ;;
        pointwise) probe "$id" direct sample success 13df980f1b525922ef6d09604039fe25b43bbb1db99d9b8f594da5b6b5e9913b ;;
        *) probe "$id" direct sample kernel.theorem.unproved 'collected 1' ;;
      esac
    done <<'CASES'
widen theorem Widen: for A, B being set st (ex x being set st x in A) holds A = B or (ex y being set st y in A);
same theorem Widen: for A, B being set st (ex x being set st x in A) holds (ex y being set st y in A);
different theorem Widen: for A, B being set st (ex x being set st x in A) holds A = B or (ex y being set st y in B);
atom theorem Widen: for A, B being set st A in B holds A = B or A in B;
both theorem Widen: for A, B being set st (ex x being set st x in A) & A in B holds A in B & (ex y being set st y in A);
specialize theorem Specialize: for A, x being set st (for y being object holds not y in A) holds not x in A;
pointwise theorem Specialize: for A, x being set st not x in A holds not x in A;
guarded theorem Specialize: for A, x being set st (for y being object st y <> x holds not y in A) holds not x in A;
CASES
  fi
  linked cprefix "$L" '' success b11037e8a6fba4ceede24fae857c8d46e620cc9d21d34b9ef36ff7c5406832bd
  unproved cbad "$L" 's/take fol_zero;/take R;/' 98
  unproved cany "$L" 's/ \& m = fol_zero//' 98
  # Check complete dependency files as entries, including the last item.
  # No open declarations occur in these files.
  linked syntax formal.source.syntax full success 27981b347d6cfc2b6815079f0d4e20f89c5cb4f539060c0ee5e33ce9bfa59865
  unproved wrongdomain formal.source.syntax '/^theorem SrcTokenSource:/,$s/fol_graph(S, n)/fol_graph(T, n)/' 190
  linked binding formal.fol.binding full success 77a095fbe536f89e09f002b2e68b8beb6484b29438be4b850448c6822857df74
  linked unboundcompose formal.fol.binding '/^  pred FolSubstComposeDef:/,$s/fol_substitution(S, G, J, d, K, C)/fol_substitution(S, G, J, d, K, missing)/' \
    checker.definition.unknown 'loaded formal.fol.binding'
  linked rup formal.fol.rup full success b15104da9133695091fcda3d516981de6928591bcc1530a856527b81b958a523
  linked unboundvaluation formal.fol.rup '/^  pred RupSatisfiableDef:/,$s/rup_models(V, M, g)/rup_models(V, M, missing)/' \
    checker.definition.unknown 'loaded formal.fol.rup'
  for m in "$S" "$F" "$L" formal.fol.semantics formal.fol.encoding formal.fol.encoding_lemmas formal.fol.sat_evidence_lemmas; do
    linked "full-$m" "$m" full subset.source.unsupported_or_inconsistent "loaded $m"
  done
  # Local reduction of the first EmptySequence goal. Retain its entire
  # conclusion and test the missing naturalness argument separately.
  {
    sed -n '8,27p;172,244p' src/formal/fol/syntax.miz
    sed -n '6,13p;38,46p' src/formal/foundation/collections.miz
    echo 'theorem EmptyReadGuard:'
    sed -n '/^theorem EmptySequence:/{n;p;}' src/formal/foundation/examples.miz
    echo '  iff fol_natural(fol_zero) by LibAtDef, FolSequenceDef, FolGraphDef, FolSetMembersDef, FolZeroDef;'
  } > "$W/guard"
  sed '/^  (fol_sequence/s/lib_none/lib_some(fol_zero)/' "$W/guard" > "$W/zerohit"
  sed 's/iff fol_natural(fol_zero) by/by FolNaturalDef, FolTransitiveDef, FolSubsetDef,/' "$W/guard" > "$W/unguarded"
  {
    sed -n '8,10p;179,183p' src/formal/fol/syntax.miz
    echo 'theorem OnlySubset: for A being set st fol_subset(A, fol_zero) holds A = fol_zero by FolSubsetDef, FolZeroDef;'
  } > "$W/ext"
  for id in guard zerohit unguarded ext; do
    cp "$W/$id" src/sample.miz
    case $id in
      guard) probe guard direct sample success a4c15e5e0e00c254cad3db68deb5706519b6e135cdd04bf84f057941c78d96fe ;;
      ext) probe ext direct sample kernel.theorem.unproved 'collected 3' ;;
      *) probe "$id" direct sample kernel.theorem.unproved 'collected 18' ;;
    esac
  done
  (cd "$W" && sha256sum -c - <<'HASHES'
f3fa6f815f6a652b09aa1c71c456822d89df6f9b742ad30fa7fe06da438fa1ea  guard
1456ea90ff04e13ac3d6a7fe5c8ffbc8f2877cabb4620ada12c7ce14607e84c5  ext
1f3cd80cab0b77a08ae9ac21ca41371d7a444fe282d21de14530331cf31ee895  binding
9e904d7a9e9d95a4972cb5acb1a426155738550ec246e54079e09c99db91a9af  sprefix
fdc67695705306ee4f846a7e4f6da232a499448036b58801d3d15cf14a3d9d89  syntax
9e881dcd8c1d4289adc65505e1327063aae1f53859a9f6710bc700614baeabd8  rup
f1cebb3a0fd6c4f66b840ae22532a9177e2bc672af91e2f79c1d01b9c962973d  local-sprefix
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
