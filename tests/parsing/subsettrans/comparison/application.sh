# #60. Use the #160 source-site API. Preserve the exact #101 strict graph.
mod=tests.parsing.subsettrans
if [[ $2 = --pilot-115 ]]; then
  repo=$root
else
  source "$root/$P/comparison/selected.sh"
  source "$root/$P/comparison/hit-inputs.sh"
  cd "$W/strict"
fi

# Use the same loader as the reference probe. Select the complete assertion
# by byte position, never by a search for the theorem name.
sed '/    let refs =/,$d' "$repo/$P/imports.rs" > "$W/probe/application.rs"
cat >> "$W/probe/application.rs" <<'RS'
    use mizar_checker::source_sequent::check_assertion_instance;
    use mizar_proof::{policy::VerifierPolicy, status};
    use mizar_session::SourceAnchor;
    use mizar_syntax::SurfaceNodeKind;

    let at = std::env::args().nth(2).unwrap().parse::<usize>().unwrap();
    let (source, _) = graph.source(&entry).ok_or("missing entry")?;
    let mut sites = source.arena().iter().filter_map(|(id, node)| {
        let SourceAnchor::Range(range) = node.origin().anchor() else {
            return None;
        };
        (node.kind() == &SurfaceNodeKind::AssertStatement && range.start == at)
            .then_some((id, *range))
    });
    let (site, span) = sites.next().ok_or("missing site")?;
    if sites.next().is_some() {
        return Err("ambiguous site".into());
    }
    println!(
        "{name} {}..{} {}",
        span.start,
        span.end,
        &text[span.start..span.end]
    );
    let refs = check_module_references(&graph).map(|refs| refs.iter().count());
    println!("references {refs:?}");
    match check_assertion_instance(&graph, site) {
        Ok(sequence) => {
            let (slot, goal) = sequence.assertion().ok_or("missing obligation")?;
            let symbol = &sequence.items()[slot].symbol;
            let (producer, _) = graph.source(symbol.module()).ok_or("missing module")?;
            let decl = producer
                .arena()
                .node(graph.declaration(symbol)?)
                .ok_or("missing declaration")?;
            let SourceAnchor::Range(origin) = decl.origin().anchor() else {
                return Err("missing declaration range".into());
            };
            println!(
                "producer {} {}..{} items {} slot {}",
                symbol.module().path().as_str(),
                origin.start,
                origin.end,
                sequence.items().len(),
                slot
            );
            println!("candidate {goal:?}");
        }
        Err(reason) => println!("collection {reason}"),
    }
    // A control changes only the scratch producer after collection.
    if let Ok(replacement) = std::fs::read("replace-after-load.miz") {
        std::fs::write("src/tests/parsing/subsettrans/tables.miz", replacement).unwrap();
        println!("changed producer after load");
    }
    status::check_assertion_instance(&graph, snapshot, &VerifierPolicy::release(), site)?;
    println!("release accepted");
    Ok(())
}
RS
printf '[[bin]]\nname="application"\npath="application.rs"\n' >> "$W/probe/Cargo.toml"
(cd "$W/probe" && cargo build --locked --offline --bin application)

if [[ $2 = --pilot-115 ]]; then
  cd "$repo"
  exec python3 "$P/comparison/pilot-115.py" "$W"
fi
if [[ $2 = --pilot-original ]]; then
  cd "$repo"
  exec python3 "$P/comparison/original-clients.py" "$W"
fi
if [[ $2 = --pilot-nat-add ]]; then
  cd "$repo"
  exec bash "$P/comparison/nat-add.sh" "$W"
fi

if [[ $2 = --pilot-binding || $2 = --pilot-groups || $2 = --pilot-classification ]]; then
  source "$repo/$P/comparison/binding.sh"
  return
fi

if [[ $2 = --pilot-assignment ]]; then
  source "$repo/$P/comparison/assignment.sh"
  return
fi

if [[ $2 = --pilot-transfer-160 ]]; then
  source "$repo/$P/comparison/transfer.sh"
  return
fi

# Unary #101 controls first. These check the selected typing path.
unsupported=algorithms.unsupported_source_types
format=indexed
cp -r "$W/unit" "$W/tiny"
cd "$W/tiny"
echo 'definition let x be set; algorithm keep(x) -> set do assert x = x; return x; end; end;' > src/hit.miz
probe reflexive selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed -i 's/ = / <> /' src/hit.miz
probe irreflexive selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed -i 's/assert x <> x; //' src/hit.miz
probe identity selected hit success 99c823b6199c6a5efe20e18b2aa033537f3a51a2aba39afff87ea5f79baacaf7
cd "$W/strict"
probe terms selected "$mod.terms" "$unsupported" "loaded $mod.terms 26" 'references 1038'

# Save complete streams. Returning from the checker alone is insufficient.
# Only the unchanged entry can earn application credit.
run_site() {
  local id=$1 offset=$2 log=${3:-application} rc=0
  "$W/target/debug/application" "$mod.terms" "$offset" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  {
    echo "$id ($rc)"
    cat "$W/$id.out" "$W/$id.err"
  } | tee -a "$W/$log.txt"
  if [[ $id = applied || $id = repeated ]]; then
    [[ $rc = 0 && ! -s $W/$id.err ]]
    grep -Fxq 'release accepted' "$W/$id.out"
  else
    [[ $rc = 1 && -s $W/$id.err ]]
  fi
}

run_site applied 25515
run_site previous 21105
run_site after 25648
sha256sum -c --quiet "$W/strict.files"
(cd "$W/main" && run_site old 25412)

cp -r "$W/strict" "$W/challenge"
cd "$W/challenge"
t="src/$P/terms.miz"
s="src/$P/tables.miz"
for id in missing plain false other; do
  case $id in
    missing) edit='s/by PilotOpenRowNonzero;/by NoSuchRow;/' ;;
    plain) edit='s/ by PilotOpenRowNonzero;/;/' ;;
    false) edit='/by PilotOpenRowNonzero;/s/<> fol_zero/= fol_zero/' ;;
    other) edit='s/by PilotOpenRowNonzero;/by PilotSlotTotal;/' ;;
  esac
  sed "$edit" "$W/strict/$t" > "$t"
  run_site "$id" 25515
done
cp "$W/strict/$t" "$t"

# Use the identical same-length edit after loading and on a fresh load.
sed '/^theorem PilotOpenRowNonzero:/,/^end;$/s/Empty, FolZeroDef/Empty, FolPairDef/' "$W/strict/$s" > replace-after-load.miz
run_site stale 25515
cmp replace-after-load.miz "$s"
mv replace-after-load.miz "$W/wrong-proof.miz"
run_site broken 25515
sed 's/^theorem PilotOpenRowNonzero:/open theorem PilotOpenRowNonzero:/' "$W/strict/$s" > "$s"
run_site unproved 25515
cp "$W/strict/$s" "$s"
sha256sum -c --quiet "$W/strict.files"
cmp "$W/application.txt" "$repo/$P/comparison/application-160.txt"

# Argument controls in the scratch graph only. Swapping two set variables
# would still instantiate the original theorem. Require a repeated argument
# in a proved specialization, then vary only the fourth actual.
sed '/by PilotOpenRowNonzero;/s/, p)/)/' "$W/strict/$t" > "$t"
run_site arity 25515 arguments
sed '/by PilotOpenRowNonzero;/s/, p)/, I)/' "$W/strict/$t" > "$t"
run_site domain 25515 arguments
cat >> "$s" <<'MIZ'

theorem RepeatedGroup:
  for g, a, t being set holds pilot_open_row(g, a, t, g) <> fol_zero
  by PilotOpenRowNonzero;
MIZ
sed 's/by PilotOpenRowNonzero;/by RepeatedGroup;/' "$W/strict/$t" > "$W/distinct.miz"
sed '/by RepeatedGroup;/s/, p)/, g)/' "$W/distinct.miz" > "$t"
run_site repeated 25515 arguments
cp "$W/distinct.miz" "$t"
run_site distinct 25515 arguments
cp "$W/strict/$t" "$t"
cp "$W/strict/$s" "$s"
sha256sum -c --quiet "$W/strict.files"
cmp "$W/arguments.txt" "$repo/$P/comparison/arguments-160.txt"

# Separate reference and mathematical controls. Keep the same four entry
# modules and compare the exact AtWrite client from the #158 probe.
cd "$W/strict"
probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677
cp -r "$W/strict" "$W/math"
cd "$W/math"
sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz "src/$P/rows.miz" "$s" > src/sample.miz
{
  echo 'import formal.fol.syntax, .rows, .tables;'
  sed -n '/^cat > "[$]W\/cited.miz" /,/^MIZ$/{ /^cat /d; /^MIZ$/d; p; }' "$repo/$P/comparison/openrow.sh"
} > "src/$P/atwrite.miz"
probe standalone direct sample success e0b608f3844c7a2912317409b9d79c54d681caf8cb7c6e6fd1377b189670925a
probe linked imported "$mod.tables" success c82f5a7683e93e0adf2e2d01527306f2dfae6b1b9ebe3771e89c5636db46f3bb
probe client imported "$mod.atwrite" success 944a79fa5105c71f55ee0de4505a787006f2c68126e7910ce7a47d61cff68202
