# Sourced by proof-checks.sh. The processor constructs all contexts and goals.
root=$PWD
cases=$root/$P/comparison
sed '/    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/state.rs"
cat >> "$W/probe/state.rs" <<'RS'
    println!("references {}", check_module_references(&graph)?.iter().count());
    let (_, blocks) = mizar_core::elaborator::lower_set_module(&graph, &[])?;
    let [block] = blocks.as_slice() else { return Err("expected one block".into()) };
    let (_, algorithm) = block.algorithms().iter().next().ok_or("no Algorithm")?;
    let ids = std::slice::from_ref(&algorithm.symbol);
    println!("lowered {}", algorithm.symbol.local().as_str());
    let seq = mizar_checker::source_sequent::check_staged_definitions(&graph, ids)?;
    let mut count = 0;
    for (i, item) in seq.items().iter().enumerate() {
        if ids.contains(&item.symbol) {
            println!("{i} {:?} {:?}", item.citations, item.cases);
            count += 1;
        }
    }
    if count == 0 { return Err("no assertions".into()) }
    let policy = mizar_proof::policy::VerifierPolicy::release();
    mizar_proof::status::check_staged_definitions(&graph, snapshot, &policy, ids)?;
    println!("release accepted {count}");
    Ok(())
}
RS
printf '[[bin]]\nname="state"\npath="state.rs"\n' >> "$W/probe/Cargo.toml"
(cd "$W/probe" && cargo build --locked --offline --bin state)

source "$cases/hit-inputs.sh"
source "$cases/transfer-inputs.sh"
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/state-target"
unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS

# Save the exact inputs, raw streams and status. Compare the ordered input
# and stdout hashes as well as the stage, count and complete diagnostic.
record() {
  local id=$1 expected=$2 module=${3:-hit} rc=0
  local input="src/${module//.//}.miz"
  local -a command=(state "$module")
  cp "$input" "$W/$id.miz"
  if [[ $id = cli-* ]]; then command=(cargo mizar verify --locked --offline); fi
  "${command[@]}" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc) $expected"
  case $expected in
    ok) [[ $rc = 0 && ! -s $W/$id.out && ! -s $W/$id.err ]] ;;
    [1-9]*) [[ $rc = 0 && ! -s $W/$id.err ]]
      grep -Fxq "release accepted $expected" "$W/$id.out" ;;
    *)
      [[ $rc = 1 ]]
      if [[ $id = cli-* ]]; then
        [[ ! -s $W/$id.out ]]
        echo "cargo mizar: formal: $expected" | cmp - "$W/$id.err"
      else
        printf 'Error: "%s"\n' "$expected" | cmp - "$W/$id.err"
      fi ;;
  esac
  printf '%-24s %s %s %s %s\n' "$id" "$(sha256sum < "$input" | cut -d' ' -f1)" \
    "$(sha256sum < "$W/$id.out" | cut -d' ' -f1)" "$rc" "$expected" >> "$W/state.txt"
}
unsupported=algorithms.unsupported_source_types
fail=kernel.assertion.unproved
mod=tests.parsing.subsettrans.terms
record strict "$unsupported" "$mod"
record cli-strict 'source.parsing: kernel.definition.existence' "$mod"
sha256sum -c --quiet "$W/current.files"

# Seven unchanged mathematical modules, plus one Algorithm at a time.
cp -r "$W/unit" "$W/row"
cd "$W/row"
cp -r "$W/current/src"/{fol,foundation,source} src/
rm src/source/parsing.miz
mkdir -p "src/$P"
cp "$W/current/src/$P"/{rows,tables}.miz "src/$P/"
variant() {
  sed "$4" "$3" > src/hit.miz
  if cmp -s "$3" src/hit.miz; then echo "unchanged $1" >&2; exit 1; fi
  record "$1" "$2"
}

# Literal RHS in an extracted Algorithm, then the evaluated input case.
sed '1,2d; 4,8d; /requires /d; /by GivenDef/d; s/row := rhs;/row := pilot_open_row(g, a, t, p);/' \
  "$cases/copy.miz" > src/hit.miz
record literal "$unsupported"
record cli-literal "hit: $unsupported"
cp "$cases/copy.miz" src/hit.miz
record copy 4
record cli-copy 'unsupported linked verification'
variant reset "$fail" "$W/copy.miz" 's/row := rhs;/row := previous;/'
variant reset-zero 4 "$W/reset.miz" 's/assert row <>/assert row =/'
variant stale "$fail" "$W/copy.miz" 's/assert row <>/assert row =/'
variant saved 5 "$W/copy.miz" '/var row := previous;/a\    const saved := row;
  /assert row <>/a\    assert saved = fol_zero;'
variant no-prior "$fail" "$W/copy.miz" '/by PilotOpenRowNonzero;/d'
variant uncited "$fail" "$W/copy.miz" 's/ by PilotOpenRowNonzero;/;/'
variant false-prior "$fail" "$W/copy.miz" 's/<> fol_zero/= fol_zero/g'
variant no-input "$fail" "$W/copy.miz" '/requires /d'
variant unknown-rhs "$fail" "$W/copy.miz" '/assert rhs =/d'

# Force a second route without a direct RHS nonzero assertion. Preserve
# the two original checkpoints and make both eliminations explicit.
{
  sed '/by PilotOpenRowNonzero;/,$d' "$W/copy.miz"
  echo '    row := rhs;'
  sed -n '453,454s/^ */    /p' "$W/current/src/$P/terms.miz"
  echo '    assert row in pilot_hits(g, a, t, p, row);'
  echo '    assert row <> fol_zero by PilotHitsDef;'
  sed -n '/return row;/,$p' "$W/copy.miz"
} > src/hit.miz
record membership 6
variant no-member "$fail" "$W/membership.miz" '/by PilotWritesDef;/d'
variant no-equality "$fail" "$W/membership.miz" '/by PilotWriteTransfer;/d'
variant reset-member "$fail" "$W/membership.miz" 's/row := rhs;/row := previous;/'
variant member-prefix 2 "$W/reset-member.miz" '/^    assert row in pilot_writes/,/^    assert row <>/d'
variant reset-first "$fail" "$W/reset-member.miz" '/^    assert pilot_writes/,/^    assert row <>/d'

# Nested terms with no caller premise, after hand substitution only.
cp "$cases/nested.miz" src/hit.miz
record nested 4
record cli-nested ok
variant nested-reset "$fail" "$W/nested.miz" 's/pilot_open_row(g, a, t, p)/fol_zero/g'
record cli-nested-reset "hit: $fail"

# Compare the two exits separately. Mutate both the serial and the
# corresponding supplied constructor. Nonzero still passes on either swap.
cp "$cases/arms.miz" src/hit.miz
record object 4
variant notation 4 "$W/object.miz" 's/tag = src_object/tag = src_notation/; /^    p := o;/d; s/row := u;/row := v;/'
for path in object notation; do
  variant "$path-distinct" 4 "$W/$path.miz" '/^    requires/s/$/ \& u <> v/'
  swap='s/var p := s;/var p := o;/; s/^    p := o;/    p := s;/;'
  if [[ $path = object ]]; then swap+='s/row := u;/row := v;/'; else swap+='s/row := v;/row := u;/'; fi
  variant "$path-swap" "$fail" "$W/$path-distinct.miz" "$swap"
  variant "$path-nonzero" 3 "$W/$path-swap.miz" '/assert (pilot_binding/d'
  variant "$path-unbound" 4 "$W/$path-swap.miz" 's/assert (pilot_binding/assert not (pilot_binding/'
  variant "$path-equal" 4 "$W/$path-swap.miz" 's/u <> v/u = v/'
  variant "$path-member" 7 "$W/$path.miz" '/assert row <> fol_zero;/a\    assert row in pilot_chosen(g, a, t, tag, o, s, p, row) by ArmsDef, PilotChosenDef, PilotSerialDef, PilotWritesDef;\n    assert pilot_chosen(g, a, t, tag, o, s, p, row) = pilot_bound_rows(g, a, t, tag, o, s, p, row) by PilotBindingTransfer;\n    assert row in pilot_bound_rows(g, a, t, tag, o, s, p, row);
    s/by ArmsDef, PilotBindingDef;/by PilotBoundRowsDef;/'
done
variant branch "$unsupported" "$W/object.miz" 's/^    p := o;/    if o <> s do p := o; end;/'

# Single target at the next anchor. Import the scan proofs unchanged.
cp "$W/current/src/$P/scan.miz" "src/$P/"
{
  sed -n '1,/^end;$/p' "$cases/arms.miz"
  cat "$cases/hit-step.miz"
} | sed 's/\.tables;/.tables, formal.tests.parsing.subsettrans.scan;/' > src/hit.miz
record object-step 14
variant notation-step 14 "$W/object-step.miz" 's/tag = src_object/tag = src_notation/; /^    p := o;/d; s/row := u;/row := v;/; /assert w = /s/, t, o)/, t, s)/'
variant no-target "$fail" "$W/object-step.miz" 's/ \& (pilot_binding g, a, t, tag, o, s, w)//'
variant no-stride "$fail" "$W/object-step.miz" '/^      (pilot_cursor/s/ \& (pilot_stride h, e, i, j, k, l)//'
variant old-cursor "$fail" "$W/object-step.miz" 's/l, w, row);/l, w, previous);/'
cp "$cases/miss.miz" src/hit.miz
record miss 7
variant miss-write "$fail" "$W/miss.miz" '/assert (row <>/i\    row := w;'
variant miss-direct "$fail" "$W/miss.miz" 's/by KeepCursor;/by PilotCrossDef;/'
cmp "$W/state.txt" "$cases/state-161.txt"
