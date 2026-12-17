# #60, comparison only. The processor owns resolution, typing and VC generation.
format=indexed
mod=tests.parsing.subsettrans
unsupported=algorithms.unsupported_source_types
source "$root/$P/comparison/selected.sh"

# Keep the three #101 unary inputs and their separate outcomes.
cp -r "$W/unit" "$W/unary"
cd "$W/unary"
echo 'definition let x be set; algorithm keep(x) -> set do assert x = x; return x; end; end;' > src/hit.miz
cp src/hit.miz "$W/equal.miz"
probe equal selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed 's/ = / <> /' "$W/equal.miz" > src/hit.miz
cp src/hit.miz "$W/unequal.miz"
probe unequal selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed 's/assert x = x; //' "$W/equal.miz" > src/hit.miz
probe identity selected hit success 99c823b6199c6a5efe20e18b2aa033537f3a51a2aba39afff87ea5f79baacaf7

# Observe each citation occurrence separately, including the earlier list.
sed '/    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/sites.rs"
cat >> "$W/probe/sites.rs" <<'RS'
    use mizar_checker::source_sequent::{check_module_set_algorithm, check_set_module};
    use mizar_resolve::resolved_ast::NameResolution;
    use mizar_session::SourceAnchor;

    println!("loaded {name} {}", graph.imports().summaries().len());
    let refs = check_module_references(&graph)?;
    println!("references {}", refs.iter().count());
    for (_, reference) in refs.iter() {
        if reference.site().spelling() != "PilotOpenRowNonzero" {
            continue;
        }
        let NameResolution::Resolved(target) = reference.resolution() else {
            return Err("unresolved".into());
        };
        let SourceAnchor::Range(span) = reference.origin().anchor() else {
            return Err("no range".into());
        };
        let symbol = target.symbol();
        let (source, _) = graph.source(symbol.module()).ok_or("no source")?;
        let decl = source
            .arena()
            .node(graph.declaration(symbol)?)
            .ok_or("no declaration")?;
        let SourceAnchor::Range(original) = decl.origin().anchor() else {
            return Err("no original range".into());
        };
        println!(
            "{}..{} {} {} {}..{}",
            span.start,
            span.end,
            symbol.module().path().as_str(),
            reference.site().spelling(),
            original.start,
            original.end
        );
    }
    let selected =
        check_module_set_algorithm(&graph).map(|(arena, origins)| (arena.len(), origins.len()));
    let staged = check_set_module(&graph, &[]).map(|(_, blocks)| blocks.len());
    println!("selected {selected:?}");
    println!("staged {staged:?}");
    selected?;
    staged?;
    Ok(())
}
RS

# Separate local entry point. The view copies node indices and anchors
# exactly as in types.rs. Record even open VCs and the bounded failure test.
sed '/use mizar_checker/d; /    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/checkpoint.rs"
cat >> "$W/probe/checkpoint.rs" <<'RS'
    use mizar_checker::typed_ast::{TypedArena, TypedNode, TypedNodeId};
    use mizar_vc::vc_ir::{GenerationSchemaVersion, VcSchemaVersion};
    let (source, symbols) = graph.source(&entry).ok_or("no entry")?;
RS
sed -n '/    let tree = source.arena();/,/    let view = TypedArena/p' "$root/$P/types.rs" >> "$W/probe/checkpoint.rs"
cat >> "$W/probe/checkpoint.rs" <<'RS'
    let checked =
        mizar_checker::type_checker::check_source_algorithm_types(source, &view, symbols)?;
    println!("typed");
    let core = mizar_core::elaborator::lower_source_algorithms(&checked)?;
    println!("seeds {}", core.obligation_seeds().len());
    let vcs = mizar_vc::generator::generate_source_algorithm_postconditions(
        &core,
        snapshot,
        &GenerationSchemaVersion::new("mizar-vc-generation-step5c14-assert-failure-v1"),
        &VcSchemaVersion::new("mizar-vc-vcset-step5c14-assert-failure-v1"),
    )?;
    for vc in vcs.vcs() {
        for fact in vc.local_context.entries() {
            println!("context {:?} {:?} {:?}", fact.id, fact.kind, fact.formula);
        }
        println!(
            "{:?} {:?} {:?} {:?}",
            vc.kind, vc.status, vc.goal, vc.premises
        );
    }
    for f in vcs.generated_formulas() {
        println!("{:?} {:?}", f.id, f.shape);
    }
    println!(
        "failure {:?}",
        mizar_vc::discharge::failed_source_algorithm_assertion(&core, &vcs)?
    );
    Ok(())
}
RS
for bin in sites checkpoint; do
  printf '[[bin]]\nname="%s"\npath="%s.rs"\n' "$bin" "$bin" >> "$W/probe/Cargo.toml"
done
(cd "$W/probe" && cargo build --locked --offline --bin sites --bin checkpoint)

# A successful verify without an assertion is only a control.
export PATH="$W/target/debug:$PATH"
cp src/hit.miz "$W/identity.miz"
for op in equal unequal identity; do
  cp "$W/$op.miz" src/hit.miz
  rc=0
  cargo mizar verify --offline --locked > "$W/verify-$op.out" 2> "$W/verify-$op.err" || rc=$?
  echo "$rc" > "$W/verify-$op.status"
  echo "verify-$op ($rc)"
  [[ ! -s $W/verify-$op.out ]]
  if [[ $op = identity ]]; then
    [[ $rc = 0 && ! -s $W/verify-$op.err ]]
  else
    [[ $rc = 1 ]]
    echo "cargo mizar: formal src/hit.miz: hit: $unsupported" | cmp - "$W/verify-$op.err"
  fi
done

# In the object profile only, observe the generated context, goal and status.
sed 's/assert x = x/assert not x = x/' "$W/equal.miz" > "$W/negated.miz"
for op in equal unequal negated; do
  cp "$W/$op.miz" src/hit.miz
  probe "set-$op" checkpoint hit "$unsupported"
  sed 's/ set/ object/g' "$W/$op.miz" > src/hit.miz
  case $op in
    equal) probe object-equal checkpoint hit success 13725fe8be53bba74c75db414a9ddb9b854fbdfe83f88cfb158a0cc3ed2b67d7 ;;
    unequal) probe object-unequal checkpoint hit "$unsupported" ;;
    negated) probe object-negated checkpoint hit success 44b96fd38801993e22932f669c85b560ca2551f123b39b81f4152e38e094184d ;;
  esac
done

# Keep the full graph. Check the exact byte ranges of BOTH references.
source "$root/$P/comparison/hit-inputs.sh"
cp -r "$W/strict" "$W/use"
cd "$W/use"
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  cmp "$repo/$rel" "$path"
done
file="src/$P/terms.miz"
tables="src/$P/tables.miz"
loaded="loaded $mod.terms 26"
target="$mod.tables PilotOpenRowNonzero 2757..3902"
prior="21262..21281 $target"
write="25564..25583 $target"
stops=("selected Err(\"$unsupported\")" "staged Err(\"$unsupported\")")
probe original sites "$mod.terms" "$unsupported" "$loaded" 'references 1038' "$prior" "$write" "${stops[@]}"
probe source-terms checkpoint "$mod.terms" "$unsupported"
sed 's/ by PilotOpenRowNonzero;/;/' "$site/terms.miz" > "$file"
probe absent sites "$mod.terms" "$unsupported" "$loaded" 'references 1037' "$prior" "${stops[@]}"
sed 's/by PilotOpenRowNonzero;/by NoSuchRow;/' "$site/terms.miz" > "$file"
probe missing sites "$mod.terms" 'name.unresolved: NoSuchRow' "$loaded"
sed '/by PilotOpenRowNonzero;/s/<> fol_zero/= fol_zero/' "$site/terms.miz" > "$file"
probe false sites "$mod.terms" "$unsupported" "$loaded" 'references 1038' "$prior" "25563..25582 $target" "${stops[@]}"
cp "$site/terms.miz" "$file"

# Same name, statement and spans. An incorrect proof in the producer is
# visible only to a separate check of that producer on this revision.
probe intact imported "$mod.tables" success c82f5a7683e93e0adf2e2d01527306f2dfae6b1b9ebe3771e89c5636db46f3bb
sed '/^theorem PilotOpenRowNonzero:/,/^end;$/s/Empty, FolZeroDef/Empty, FolPairDef/' "$site/tables.miz" > "$tables"
probe stale sites "$mod.terms" "$unsupported" "$loaded" 'references 1038' "$prior" "$write" "${stops[@]}"
probe stale-math imported "$mod.tables" kernel.theorem.unproved "loaded $mod.tables" 'collected 214'

# Mathematical comparison only. No Algorithm proof or new original target.
cat > "$W/cited.miz" <<'MIZ'

theorem AtWrite:
  for g, a, t, p being set holds pilot_open_row(g, a, t, p) <> fol_zero
  by PilotOpenRowNonzero;
MIZ
cat "$site/tables.miz" "$W/cited.miz" > "$tables"
probe cited imported "$mod.tables" success 60cc24e6c64a93e6dc2700439e048c26127fcb5a32c02995c8bdfcca136a22d7
for edit in uncited reversed; do
  if [[ $edit = uncited ]]; then change='s/  by PilotOpenRowNonzero;/  ;/'; else change='s/<> fol_zero/= fol_zero/'; fi
  { cat "$site/tables.miz"; sed "$change" "$W/cited.miz"; } > "$tables"
  probe "$edit" imported "$mod.tables" kernel.theorem.unproved "loaded $mod.tables" 'collected 215'
done
cp "$site/tables.miz" "$tables"
sha256sum -c --quiet "$W/strict.files"
{ echo 'import formal.fol.syntax, .rows, .tables;'; cat "$W/cited.miz"; } > "src/$P/atwrite.miz"
probe cross-ref refs "$mod.atwrite" success 702e487b1213658887a618ba81d5b07b189021f1c97ff38ebdf31db8ebb660e5
probe cross-proof imported "$mod.atwrite" checker.definition.citation "loaded $mod.atwrite"

# The selected path also has an arity limit. Hold four inputs and the
# contract fixed while varying the assertion and visibility in staged typing.
cp -r "$W/strict" "$W/four"
cd "$W/four"
sed -n '/^cat > src\/hit.miz /,/^MIZ$/{ /^cat /d; /^MIZ$/d; p; }' "$site/comparison/anchor.sh" > "$W/four.miz"
grep -F 'assert pilot_open_row(' "$W/four.miz" | sed 's/^ *//' |
  cmp - <(sed -n '/by PilotOpenRowNonzero;/s/^ *//p' "$site/terms.miz")
cp "$W/four.miz" src/hit.miz
probe four-cited sites hit "$unsupported" 'loaded hit 7' 'references 3' "261..280 $target" "${stops[@]}"
sed 's/ by PilotOpenRowNonzero;/;/' "$W/four.miz" > src/hit.miz
probe four-absent sites hit "$unsupported" 'loaded hit 7' 'references 2' "${stops[@]}"
sed 's/<> fol_zero/= fol_zero/' "$W/four.miz" > src/hit.miz
probe four-false sites hit "$unsupported" 'loaded hit 7' 'references 3' "260..279 $target" "${stops[@]}"
sed '/assert/d' "$W/four.miz" > src/hit.miz
probe four-erased sites hit "$unsupported" 'loaded hit 7' 'references 0' "${stops[0]}" 'staged Ok(1)'
sed '/assert/d;s/algorithm anchor/private algorithm anchor/' "$W/four.miz" > src/hit.miz
probe four-private sites hit "$unsupported" 'loaded hit 7' 'references 0' "${stops[@]}"
