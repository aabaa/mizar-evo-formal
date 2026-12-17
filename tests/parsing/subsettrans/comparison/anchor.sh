# Sourced by hit.sh. Keep the four-argument checkpoint distinct from
# both the selected unary control and the executable transfer.
cd "$W/row"
export CARGO_TARGET_DIR="$W/row-target"
cat > src/lib.rs <<'RS'
include!(concat!(env!("OUT_DIR"), "/generated.rs"));
RS
cat > build.rs <<'RS'
fn main() {
    println!("cargo::rerun-if-env-changed=MIZAR_GENERATED_RS");
    let code = std::env::var("MIZAR_GENERATED_RS").unwrap();
    let out = std::path::PathBuf::from(std::env::var_os("OUT_DIR").unwrap());
    std::fs::write(out.join("generated.rs"), code).unwrap();
}
RS
cat > src/hit.miz <<'MIZ'
import formal.fol.syntax, formal.tests.parsing.subsettrans.rows, formal.tests.parsing.subsettrans.tables;
definition
  let g, a, t, p be set;
  algorithm anchor(g, a, t, p) -> set
    ensures result = a
  do
    assert pilot_open_row(g, a, t, p) <> fol_zero by PilotOpenRowNonzero;
    return a;
  end;
end;
MIZ
cat > src/client.miz <<'MIZ'
import .hit;
definition
  let g, a, t, p be set;
  algorithm relay(g, a, t, p) -> set
    ensures result = a
  do
    return anchor(g, a, t, p);
  end;
end;
MIZ
cp src/hit.miz "$W/hit.miz"
probe anchor-refs refs hit success 86b3ba86db92b9e5fbf68a77837e9f70eead3cb8dc96715b73d4042fd25baf80
sed -n '/assert /s/^ *//p' "$W/hit.miz" | cmp - <(sed -n '/by PilotOpenRowNonzero;/s/^ *//p' "$site/terms.miz")

# Eliminate multiple parameters, contract and caller. Keep the helper,
# constructor and all its imports, including on the path without the assertion.
sed -e 's/let g, a, t, p be set;/let x be set;/' -e 's/anchor(g, a, t, p)/write(x)/' -e '/ensures result/d' -e 's/    return a;/    return pilot_open_row(g, a, t, p);/' -e 's/g, a, t, p/x, x, x, x/g' "$W/hit.miz" > "$W/unary.miz"
cp "$W/unary.miz" src/hit.miz
probe tiny-unary selected hit "$unsupported" 'loaded hit 7' 'references 4'
sed 's/ by PilotOpenRowNonzero;/;/' "$W/unary.miz" > src/hit.miz
probe tiny-plain selected hit "$unsupported" 'loaded hit 7' 'references 3'
sed '/assert/d' "$W/unary.miz" > src/hit.miz
probe tiny-erased selected hit success 4a5fc23e44b18f5c3163a65c39807bf70ea17fe4fe38046feebaebe4ef053b50

# Ordinary staging checks the nine-file closure. Changing the returned
# parameter must fail even without an assertion. No constructor provider.
for kind in cited false plain wrong-serial construct pass; do
  reason="hit: $unsupported"
  case $kind in
    cited) edit='' ;;
    false) edit='s/<> fol_zero/= fol_zero/' ;;
    plain) edit='s/ by PilotOpenRowNonzero;/;/' ;;
    wrong-serial) edit='/assert/d; s/return a;/return p;/'; reason='unsupported linked verification' ;;
    construct) edit='/assert/d; /ensures/d; s/return a;/return pilot_open_row(g, a, t, p);/' ;;
    pass) edit='/assert/d'; reason='' ;;
  esac
  sed "$edit" "$W/hit.miz" > src/hit.miz
  cp src/hit.miz "$W/row-$kind.miz"
  cli "row-$kind" check "$reason"
done
cli row-verify verify
cli row-build build
host=$(rustc -vV | sed -n 's/^host: //p')
run_clean() {
  local id=$1 rc=0
  shift
  "$@" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  [[ $rc = 0 && ! -s $W/$id.out && ! -s $W/$id.err ]]
}
run_clean row-rustc rustc --edition=2021 --extern "formal=$CARGO_TARGET_DIR/$host/debug/libformal.rlib" \
  "$site/comparison/anchor.rs" -o "$W/anchor"
run_clean row-run "$W/anchor"

# Keep the checked transfer unchanged. A stale success for a changed
# mathematical dependency must not authorize even this caller.
file="src/$P/tables.miz"
sed '/^theorem PilotOpenRowNonzero:/,/^proof$/s/<> fol_zero/= fol_zero/' "$site/tables.miz" > "$file"
cp "$file" "$W/changed.miz"
cli changed check "$mod.tables: kernel.theorem.unproved"
cp "$site/tables.miz" "$file"

# No imports, no constructor, no citations. Only the checkpoint varies.
cp -r "$W/unit" "$W/tiny"
cd "$W/tiny"
echo 'definition let x be set; algorithm keep(x) -> set do assert x = x; return x; end; end;' > src/hit.miz
probe reflexive selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed -i 's/ = / <> /' src/hit.miz
probe irreflexive selected hit "$unsupported" 'loaded hit 0' 'references 0'
sed -i 's/assert x <> x; //' src/hit.miz
probe identity selected hit success 99c823b6199c6a5efe20e18b2aa033537f3a51a2aba39afff87ea5f79baacaf7
