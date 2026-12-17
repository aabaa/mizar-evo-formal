# Sourced by imports.sh. Both packages have no Base dependency.
format=indexed
for name in proof strict; do
  cp -r "$W/unit" "$W/$name"
  D="$W/$name/src"
  (cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$D/")
  (cd "$root" && cp --parents "$P"/{leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,append,coverage}.miz "$D/")
done
(cd "$root/formal" && cp --parents source/parsing.miz "$D/")
(cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check}.miz "$D/")

cd "$W/proof"
fol=src/fol/syntax.miz
libs=("$fol" src/foundation/{integers,collections,data}.miz src/source/syntax.miz)
control() {
  local id=$1 edit=$2
  sed "$edit" "$W/$name.miz" > "$W/$id.miz"
  if cmp -s "$W/$name.miz" "$W/$id.miz"; then echo "unchanged $id" >&2; exit 1; fi
  cp "$W/$id.miz" "$file"
  probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" "collected $count"
  cp "$W/$name.miz" "$file"
}

while read -r name count linked direct; do
  file="src/$P/$name.miz"
  mod="tests.parsing.subsettrans.$name"
  case $name in
    leaves) files=("${libs[@]}" "$file") ;;
    coverage) files=("${libs[@]}" "src/$P"/{leaves,spellings,readings}.miz "$file") ;;
    scan) files=("$fol" "$file") ;;
    append) files=("${libs[@]}" "src/$P"/{rows,tables,occurrences}.miz "$file") ;;
    *) exit 2 ;;
  esac
  cp "$file" "$W/$name.miz"
  sed '/^import /d' "${files[@]}" > src/sample.miz
  cp src/sample.miz "$W/local-$name.miz"
  probe "$name" imported "$mod" success "$linked"
  probe "local-$name" direct sample success "$direct"
  case $name in
    leaves)
      control arbitrary-get '/^theorem PilotGetRow:/,/^  assume Data:/s/(pilot_get R, i, z)/(pilot_get R, i, i)/'
      control failed-read '/^theorem PilotOperandRead:/,/^  Row:/s/or q = fol_zero/or p <> fol_zero/'
      control no-get-proof '/^theorem PilotOperandRead:/,$s/by PilotGetRow;/;/' ;;
    coverage)
      control no-root '/^theorem PilotTreeBounds:/,/^  assume Tree:/s/last in K \& //'
      control no-parent '/^theorem PilotTreeBounds:/,/^  Shape:/s/(pilot_parents N, n, last) \& //'
      control open-edge '/^theorem PilotTreeBounds:/,/^  Shape:/s/ \& (pilot_closed N, n, last, K)//'
      control missing-var '/^theorem PilotAllKeys:/,/^  assume Complete:/s/ \& pilot_missing(n, K) = fol_zero//'
      control extra-provider '/^  pred PilotProviderTagsDef:/,/^end;/s/or i = d/or i in K/'
      control extra-client '/^  pred PilotClientTagsDef:/,/^end;/s/implies (pilot_client_use i, a, b, c, d, e, f)/implies i in K/' ;;
    scan)
      control odd-start '/^  pred PilotLiveDef:/,/^end;/s/j = fol_zero or/j = fol_zero or j = fol_one or/'
      control odd-target '/^theorem PilotAnchorStep:/,/^  Scale:/s/e = fol_zero/e = fol_one/'
      control no-skip 's/by PilotSkip;/;/'
      control beyond '/^theorem PilotCloseGroup:/,/^  Bounds:/s/ \& (h = i implies e in n)//'
      control early-scan '/^theorem PilotCloseScan:/,$s/not i in n/i in n/' ;;
    append)
      control swapped-length '/^theorem PilotActualConcat:/,/^proof$/s/i = n \& j = b/i = m \& j = b/'
      control no-domain '/^theorem PilotActualConcat:/,/^  Left:/s/(pilot_exact S)/(pilot_exact R)/'
      control bad-offset '/^theorem PilotTraceZero:/,/^proof$/s/lib_nat_add n, fol_zero, n/lib_nat_add n, fol_one, n/'
      control wrong-middle '/^theorem PilotTwoStep:/,/^proof$/s/y = a/y = n/'
      control one-ahead '/^theorem PilotUpdate:/,/^  Law:/s/(fol_successor n, k)/(fol_successor m, k)/'
      control early-table '/^theorem PilotCloseTable:/,/^  Length:/s/not u in n/u in n/' ;;
  esac
done <<'CASES'
leaves 201 97620f5aaa3b1894d0eeeca14298570e7afe7b987b739ab579a11f4523ac0b9c 134688c110b75b52d980dc9f45fef8bd9589c4fc79d077e6a56e01c5f62fd03a
coverage 230 e4a667094574e4ab662f728f5ee53b1f1a64c8aaee427af2c43e3cdd6323c83d 19f0fa02c413b4cb575fbec33e1b72ed9a0eaa3eb4fc022c0ea2b964c0727b02
scan 85 bdb768708fd9f07875a8dc2ff32c1f53183996f990a4648ba5f6744c50ff4d45 7c7bcdf674feedfa268296405c5cfeecc784e971cc2e66af11922d95b510f53d
append 259 fcc69c73d709f54f265a425205c228117ce2603cf0b8c85ababfe8bc89423145 0a4d8771158b30680d9dfdae084fe93068f2d690dd7ba3d309cf89ce0b92c8e9
CASES

# Only the location of the cited theorem changes.
cp -r "$W/unit" "$W/micro"
cd "$W/micro"
echo 'theorem Reflexive: for x being set holds ex y being set st y = x proof let x be set; take x; thus thesis; end;' > src/premise.miz
echo 'theorem Again: for x being set holds ex y being set st y = x by Reflexive;' > src/claimant.miz
cat src/{premise,claimant}.miz > src/sample.miz
probe together imported sample success 17b010577a3140abe8af85e3cad0e043b90c017e1bf07bc3acf2df7944957cc9
sed -i '1i import .premise;' src/claimant.miz
probe apart imported claimant checker.definition.citation 'loaded claimant'

# Test reference resolution and the selected set entry on the same graph.
sed '/    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/selected.rs"
cat >> "$W/probe/selected.rs" <<'RS'
    println!("loaded {name} {}", graph.imports().summaries().len());
    println!("references {}", check_module_references(&graph)?.iter().count());
    let (arena, origins) = mizar_checker::source_sequent::check_module_set_algorithm(&graph)?;
    println!("typed {} {}", arena.len(), origins.len());
    Ok(())
}
RS
printf '[[bin]]\nname="selected"\npath="selected.rs"\n' >> "$W/probe/Cargo.toml"
(cd "$W/probe" && cargo build --locked --offline --bin selected)

# The #98 strict package, byte-for-byte on the later comparison processor.
mkdir "$W/history"
git -C "$root" archive 3c171b3bf525c85c5eae1a1aba54f3d5e05abe41 formal "$P" | tar -xC "$W/history"
cp -r "$W/unit" "$W/previous"
(cd "$W/history" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,positions,readings,leaves,rows,tables,occurrences,scan,walk,spellings,append,terms,reference,check}.miz "$W/previous/src/")
(cd "$W/history/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/{syntax,parsing}.miz "$W/previous/src/")
cd "$W/previous"
mod=tests.parsing.subsettrans
probe previous-terms selected "$mod.terms" algorithms.unsupported_source_types \
  "loaded $mod.terms 22" "references 427"

cd "$W/strict"
while read -r entry imports refs; do
  probe "strict-$entry" selected "$mod.$entry" algorithms.unsupported_source_types \
    "loaded $mod.$entry $imports" "references $refs"
done <<'ENTRIES'
whole 12 504
terms 23 827
reference 24 377
check 25 118
ENTRIES
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/strict-target"
for action in check build; do
  id=strict-cargo-$action
  rc=0
  cargo mizar "$action" --offline --locked > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  [[ $rc = 1 && ! -s $W/$id.out ]]
  echo 'cargo mizar: formal: fol.syntax: algorithms.unsupported_source_types' | cmp - "$W/$id.err"
done

for kind in invariant assert; do
  case $kind in
    invariant) edit='s/by PilotCutDef, PilotLiveDef, PilotAnchorStep;/by PilotCutDef, PilotLiveDef, NoSuchStep;/' ;;
    assert) edit='s/by PilotActualConcat;/by NoSuchStep;/' ;;
  esac
  sed "$edit" "src/$P/terms.miz" > "src/$P/wrong.miz"
  probe "missing-$kind" refs "$mod.wrong" 'references: name.unresolved: NoSuchStep'
  mv "src/$P/wrong.miz" "$W/missing-$kind.miz"
done
