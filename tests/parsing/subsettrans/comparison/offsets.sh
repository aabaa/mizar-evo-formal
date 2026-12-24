# Sourced from imports.sh. Use the release policy on the actual modules
# and independently on the same declarations with imports flattened.
format=indexed
base=57ead5d2d1e9c0a4fbda84a817226716aeb96534
mod=tests.parsing.subsettrans
lib=foundation.collection_lemmas
pair=src/foundation/collection_lemmas.miz
single=src/$P/singleton.miz
cp -r "$W/unit" "$W/offset-package"
cd "$W/offset-package"
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz \
  source/{syntax,parsing}.miz "$W/offset-package/src/")

# Match #101's unmodified #100 strict inputs. Reuse those three refusals.
cp -r "$W/offset-package" "$W/strict100"
git -C "$root" archive "$base" "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check}.miz \
  "$P"/{leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,append,coverage,bytes,projections,reach}.miz |
  tar -xC "$W/strict100/src"
(cd "$W/strict100" && find . -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > "$W/strict100.files")
(cd "$W" && echo 'f40327ae781b9b71de9590e21d2650ed0f1dd1613d0baaba547e72cbc0361c1d  strict100.files' | sha256sum -c -)

git -C "$root" show 94a252c69d40df8a67623819ed0169b890e5fdd4:formal/foundation/collection_lemmas.miz > "$pair"
# The later strict group proofs add imports to singleton.
git -C "$root" archive 58de8b751b66fa52e276261871373667543d0661 "$P"/{singleton,read,calls}.miz |
  tar -xC "$W/offset-package/src"
git -C "$root" show "$base":formal/foundation/collection_lemmas.miz > "$W/old-collection"
git -C "$root" show "$base":"$P/singleton.miz" > "$W/old-singleton"
for name in PlanPairInjective PlanGraphLookup PlanBoundaryDomain PilotZeroGraph; do
  old=$W/old-collection new=$pair
  if [[ $name = PilotZeroGraph ]]; then old=$W/old-singleton new=$single; fi
  sed -n "/^open .* $name:/,/^proof$/{ /^open \|^proof$/d;p; }" "$old" > "$W/$name.goal"
  test -s "$W/$name.goal"
  sed -n "/^theorem $name:/,/^proof$\|^  by PilotSingleRow;$/ { /^theorem \|^proof$\|^  by /d;p; }" "$new" |
    cmp - "$W/$name.goal"
done
for file in "$W/old-singleton" "src/$P/read.miz"; do
  sed -n '/^definition$/,/^end;$/p; /^:: 2\./,$p' "$file" > "$W/$(basename "$file").client"
done
cmp "$W/old-singleton.client" "$W/read.miz.client"
sed -n '10,11p' src/source/parsing.miz | sed 's/\bit\b/c/g' > "$W/branches"
sed -n '/pred PilotSumDef:/,+2p' "$single" | tail -2 | cmp - "$W/branches"

find . -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum > "$W/offset-package.files"
(cd "$W" && echo '9b8373ab4523055e53b2f8c87d987646f7adf7f2066498448f1ba1e6895402a7  offset-package.files' | sha256sum -c -)
probe refs-singleton refs "$mod.singleton" success ef6328d3408f3cd2dc7eb7eb90317162c449910e1eed7a545ab18d2540fcc32b
probe refs-read refs "$mod.read" success 301601636a5c321483758b8fc8104e9524e4191ca66489058e8d76c8499f7b26
probe refs-calls refs "$mod.calls" success 9beb12b86157a1ac1665f559d048145ecad374132a3564a873c979d28246d051
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/offset-package-target"
for action in check verify build; do
  id=ordinary-$action
  rc=0
  cargo mizar "$action" --offline --locked > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  [[ $rc = 1 && ! -s $W/$id.out ]]
  echo 'cargo mizar: formal: foundation.collection_lemmas: subset.source.unsupported_or_inconsistent' | cmp - "$W/$id.err"
done
sha256sum --quiet -c "$W/offset-package.files"
probe complete imported "$lib" subset.source.unsupported_or_inconsistent "loaded $lib"

# Preserve the full ordinary input. Only the collection prefix ends
# before an open item. The singleton is checked through its last line.
cp -r "$W/offset-package" "$W/offset-math"
cd "$W/offset-math"
sed '/^open theorem PlanAppendExistsUnique:/,$d' "$W/offset-package/$pair" > "$pair"
probe first-open imported "$lib" subset.source.unsupported_or_inconsistent "loaded $lib"
sed '/^open theorem PlanGraphExtensional:/,$d' "$W/offset-package/$pair" > "$pair"
common=(src/fol/syntax.miz src/foundation/{integers,collections}.miz)
probe collection imported "$lib" success 0a33cb37113de0d2426cef20c15f24ecf519b7ba7ad0960d04ab5fa32d744be0
sed '/^import /d' "${common[@]}" "$pair" > src/sample.miz
cp src/sample.miz "$W/collection.miz"
probe local-collection direct sample success e78dd01e1aed61c65d7768d11b7ac08bb341f0dabe1c58d1335282f2e8f471ef
probe singleton imported "$mod.singleton" success b34289b07bdb0c660c9bea4502df0674ad2caeb7a2fcc2cfd74efc7fca30b4fa
sed '/^import /d' "${common[@]}" src/foundation/data.miz src/source/syntax.miz "$single" > src/sample.miz
cp src/sample.miz "$W/singleton.miz"
probe local-singleton direct sample success d7e59b42c7a80ca57adfdbd5f9c670cbcca967fea1f26c2380e5f5902909781d

control() {
  local id=$1 edit=$2
  sed "$edit" "$W/original" > "$file"
  if cmp -s "$W/original" "$file"; then echo "unchanged $id" >&2; exit 1; fi
  cp "$file" "$W/$id.miz"
  probe "$id" imported "$module" kernel.theorem.unproved "loaded $module" "collected $count"
  cp "$W/original" "$file"
}
file=$pair module=$lib count=106
cp "$file" "$W/original"
control swapped '/^theorem PlanPairInjective:/,/^proof$/s/a = c \& b = d/a = d \& b = c/'
control payload '/^theorem PlanGraphLookup:/,/^proof$/s/x in A/y in A/'
control endpoint '/^theorem PlanBoundaryDomain:/,/^proof$/s/ or i = n$//'
file=$single module=$mod.singleton count=212
cp "$file" "$W/original"
control wrong-index '/^theorem PilotZeroGraph:/,/^  by PilotSingleRow;/s/i = fol_zero/i = fol_one/'
control empty-trace 's/take src_seq1(n), fol_one;/take fol_zero, fol_one;/'
control fixed-point '/^theorem PilotMakeSuccessor:/,/^proof$/s/m = pilot_succ(n)/m = n/'
control wrong-last '/^theorem PilotPush:/,/^proof$/s/, n, t) \&$/, n, n) \&/'
control short-trace '/^theorem PilotAddOffsets:/,/^proof$/s/pilot_sum(a, fol_two, c)/pilot_sum(a, fol_two, b)/'
control three '/^theorem PilotFourWitness:/,/^proof$/s/pilot_succ(pilot_succ(fol_two))/pilot_succ(fol_two)/'

# Add only the first pending function after the checked witness.
sed -n '7,12p' src/source/parsing.miz > "$W/general.miz"
sed '/^  let a, b be set;/d;s/pc_add(a, b)/pc_sum_four/;s/\ba\b/fol_two/g;s/\bb\b/fol_two/g' \
  "$W/general.miz" > "$W/fixed.miz"
for kind in fixed general; do
  cat "$W/offset-package/$single" "$W/$kind.miz" > "$single"
  probe "$kind" imported "$module" kernel.definition.existence "loaded $module" "collected 213"
done
cp "$W/offset-package/$single" "$single"

# Isolate the definition check without arithmetic, imports or private symbols.
cat > "$W/witness.miz" <<'MIZ'
theorem IdentityWitness:
  for a being set holds ex r being set st a = r & (for x being set st a = x holds x = r)
proof
  let a be set;
  take a;
  thus thesis;
end;
MIZ
cat > "$W/identity.miz" <<'MIZ'
definition
  let a be set;
  func IdentityDef: identity(a) -> set means a = it;
end;
MIZ
cp "$W/witness.miz" src/sample.miz
probe witness direct sample success ac5896a58bd4617897b8f2f8a66158e9ef3e21ad573525e300f255635aa700f1
sed 's/take a;/take {};/' "$W/witness.miz" > src/sample.miz
probe empty direct sample kernel.theorem.unproved 'collected 1'
cp "$W/witness.miz" src/sample.miz
sed 's/a = it;/it = a;/' "$W/identity.miz" >> src/sample.miz
probe left direct sample success db726d8cd6e63fd2040e5937e31464258f970f6db84fbf2742a972019ea236d7
cat "$W/witness.miz" "$W/identity.miz" > src/sample.miz
probe right direct sample kernel.definition.existence 'collected 2'
sed 's/a = it;/it = it;/' "$W/identity.miz" > "$W/unconstrained.miz"
cat "$W/witness.miz" "$W/unconstrained.miz" > src/sample.miz
probe any direct sample kernel.definition.uniqueness 'collected 2'

# Try explicit correctness justifications from O sections 10.3.2 and 10.6.
cat "$W/witness.miz" "$W/identity.miz" | sed '/means a = it;/a\  existence by IdentityWitness;\n  uniqueness by IdentityWitness;' > src/sample.miz
probe explicit direct sample subset.source.unsupported_or_inconsistent
cat "$W/witness.miz" "$W/identity.miz" | sed '/means a = it;/a\  existence\n  proof\n    take a;\n    thus thesis;\n  end;\n  uniqueness by IdentityWitness;' > src/sample.miz
probe block-identity direct sample subset.source.unsupported_or_inconsistent
cat "$W/witness.miz" "$W/identity.miz" | sed '/means a = it;/a\  existence;\n  uniqueness;' > src/sample.miz
probe bare direct sample kernel.definition.existence 'collected 2'
sed '/^end;$/i\  existence by PilotFourWitness;' "$W/fixed.miz" > "$W/with-proof.miz"
cat "$W/offset-package/$single" "$W/with-proof.miz" > "$single"
probe fixed-cited imported "$module" 'load: declaration.unsupported-notation'
cp "$W/offset-package/$single" "$single"
cat "$W/singleton.miz" "$W/with-proof.miz" > src/sample.miz
probe fixed-cited-local direct sample subset.source.unsupported_or_inconsistent

# Each package now has one mathematical root. Preserve the imported
# graph and the collection boundary used in the release checks above.
cp -r "$W/offset-math" "$W/only-singleton"
cd "$W/only-singleton"
rm src/sample.miz src/source/parsing.miz "src/$P/read.miz" "src/$P/calls.miz"
cp -r "$W/only-singleton" "$W/only-collection"
rm "$pair"
(cd "$W/only-collection" && rm "$single" src/source/syntax.miz src/foundation/data.miz)
for rootname in only-singleton only-collection; do
  cd "$W/$rootname"
  for action in check verify; do
    id=$rootname-$action
    rc=0
    cargo mizar "$action" --offline --locked > "$W/$id.out" 2> "$W/$id.err" || rc=$?
    echo "$rc" > "$W/$id.status"
    echo "$id ($rc)"
    [[ $rc = 0 && ! -s $W/$id.out && ! -s $W/$id.err ]]
  done
done

cp -r "$W/only-singleton" "$W/offset-role"
cd "$W/offset-role"
sed -i 's/^theorem PilotZeroGraph:/lemma PilotZeroGraph:/' "$single"
probe role imported "$mod.singleton" checker.definition.context "loaded $mod.singleton"

# Re-state each result by its label, first locally and then across imports.
cp -r "$W/offset-math" "$W/offset-client"
cd "$W/offset-client"
rm src/sample.miz src/source/parsing.miz "src/$P/read.miz" "src/$P/calls.miz"
cat > src/client.miz <<'MIZ'
import .fol.syntax as FolSyntax, .foundation.integers, .source.syntax;
import .foundation.collection_lemmas, .tests.parsing.subsettrans.singleton;
theorem ClientRows:
  (fol_sequence fol_zero, fol_zero) &
  (fol_sequence src_seq1(fol_zero), fol_one) &
  (for i, x being set holds
    ((fol_value src_seq1(fol_zero), i, x) iff i = fol_zero & x = fol_zero))
  by PilotZeroGraph;
theorem ClientLookup:
  for R, A, x, y, z being set st fol_graph(R, A) holds
    (fol_value(R, x, y) implies x in A) &
    ((fol_value(R, x, y) & fol_value(R, x, z)) implies y = z)
  by PlanGraphLookup;
MIZ
cp src/client.miz "$W/client-both"
sed '/^import /d' "${common[@]}" "$pair" src/foundation/data.miz src/source/syntax.miz "$single" src/client.miz > src/sample.miz
probe client-flat direct sample success da6f25288a5119bbe55c33d5f458cb0e4740826f0591d73ed5bc5ba588ac44e0
while read -r label hash; do
  sed -n "1,2p;/^theorem $label:/,/^  by /p" "$W/client-both" > src/client.miz
  cp src/client.miz "$W/$label.miz"
  probe "refs-$label" refs client success "$hash"
  probe "cite-$label" imported client checker.definition.citation 'loaded client'
done <<'HASHES'
ClientRows daf9d524c8718e91356ee543063f14d99d08e637eea67e368733776f78a3d01e
ClientLookup c9335c7de2bd002eba8091f9c36d145f4c3267fe81d8c221d7cd6bd87a0d3630
HASHES
