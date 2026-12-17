# Sourced by imports.sh. No Base modules or external providers.
format=indexed
mod=tests.parsing.subsettrans
site="$root/$P"
baseline=57ead5d2d1e9c0a4fbda84a817226716aeb96534
source "$site/comparison/selected.sh"
export PATH="$W/target/debug:$PATH" LC_ALL=C
# Build the test packages with Cargo's default dev profile. The
# optimization settings in the launcher apply to the processor and probes.
unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS

# Keep every CLI verdict, including the first module and exact reason.
cli() {
  local id=$1 action=$2 reason=${3-} rc=0
  cargo mizar "$action" --locked --offline > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  if [[ -n $reason ]]; then
    [[ $rc = 1 && ! -s $W/$id.out ]]
    echo "cargo mizar: formal: $reason" | cmp - "$W/$id.err"
  elif [[ $action = build ]]; then
    # Cargo writes build progress to stderr. Check the product by linking below.
    [[ $rc = 0 && ! -s $W/$id.out ]]
  else
    [[ $rc = 0 && ! -s $W/$id.out && ! -s $W/$id.err ]]
  fi
}

# Use original files and paths. Check that ordinary is unchanged from
# #100, and that strict differs from it only in terms.miz.
cp -r "$W/unit" "$W/ordinary"
D="$W/ordinary/src"
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/{syntax,parsing}.miz "$D/")
cp -r "$W/ordinary" "$W/strict"
cp "$root/formal/foundation/collection_lemmas.miz" "$D/foundation/"
(cd "$root" && cp --parents "$P"/{singleton,calls}.miz "$D/")
(cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check,leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,append,coverage,bytes,projections,reach}.miz "$W/strict/src/")
cp -r "$W/strict" "$W/main"
git -C "$root" show "$baseline:$P/terms.miz" > "$W/main/src/$P/terms.miz"
for pack in ordinary main strict; do
  cd "$W/$pack"
  if [[ $pack != strict ]]; then
    for path in src/{fol,foundation,source,"$P"}/*.miz; do
      rel=formal/${path#src/}
      if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
      git -C "$root" show "$baseline:$rel" | cmp - "$path"
    done
  fi
  export CARGO_TARGET_DIR="$W/$pack-target"
  reason='source.parsing: kernel.definition.existence'
  if [[ $pack = ordinary ]]; then reason='foundation.collection_lemmas: subset.source.unsupported_or_inconsistent'; fi
  find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/$pack.files"
  for action in check verify build; do cli "$pack-$action" "$action" "$reason"; done
  sha256sum -c --quiet "$W/$pack.files"
done

# Selected typing checks the entry, a different path from CLI staging.
cd "$W/strict"
unsupported=algorithms.unsupported_source_types
while read -r entry imports refs; do
  probe "selected-$entry" selected "$mod.$entry" "$unsupported" "loaded $mod.$entry $imports" "references $refs"
done <<'ENTRIES'
whole 12 504
terms 26 1038
reference 27 377
check 28 118
ENTRIES
file="src/$P/terms.miz"
grep -Fxq '              assert pilot_open_row(g, a, t, p) <> fol_zero by PilotOpenRowNonzero;' "$file"
sed '/by PilotOpenRowNonzero;/s/<> fol_zero/= fol_zero/' "$site/terms.miz" > "$file"
cp "$file" "$W/false.miz"
probe strict-false selected "$mod.terms" "$unsupported" "loaded $mod.terms 26" 'references 1038'
sed 's/by PilotOpenRowNonzero;/by NoSuchRow;/' "$site/terms.miz" > "$file"
cp "$file" "$W/missing.miz"
probe strict-missing selected "$mod.terms" 'name.unresolved: NoSuchRow' "loaded $mod.terms 26"
cp "$site/terms.miz" "$file"
sha256sum -c --quiet "$W/strict.files"

# No Algorithm in these proof packages. Use a copy of the declaring
# module so that the previous proof is an available local citation.
cp -r "$W/unit" "$W/proof"
cd "$W/proof"
cp -r "$W/strict/src"/{fol,foundation,source} src/
rm src/source/parsing.miz
mkdir -p "src/$P"
cp "$site"/{rows,tables}.miz "src/$P/"
cp -r "$W/proof" "$W/row"
cp -r "$W/proof" "$W/arith"
negative() {
  local id=$1 edit=$2
  sed "$edit" "$claim" > "$W/$id.miz"
  if cmp -s "$claim" "$W/$id.miz"; then echo "unchanged $id" >&2; exit 1; fi
  cat "$site/$name.miz" "$W/$id.miz" > "$file"
  probe "$id" imported "$mod.$name" kernel.theorem.unproved "loaded $mod.$name" "collected $count"
}
name=tables
count=216
file="src/$P/tables.miz"
claim="$site/comparison/hit.miz"
cat "$claim" >> "$file"
sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz "src/$P/rows.miz" "$file" > src/sample.miz
probe local-hit direct sample success a6877bf53cf18603cf62baaa726b55be16c0b66ad867973a2a1e4c7a961ba44a
probe linked-hit imported "$mod.tables" success ab250d7d128ceac0e4c3eba95e217c138197c765f2ddddf5ed623e93d6e06f1f
negative no-cite '/^theorem FirstHit:/,$s/ by PilotOpenRowNonzero;/;/'
negative wrong-result '/^theorem ProviderX:/,/^  by /s/<> fol_zero/= fol_zero/'
negative stale 's/row = pilot_open_row(g, a, t, p)/row = previous/g'
negative overwrite 's/name \& previous = fol_zero \& row/name \& row/g'
negative miss 's/spelling <> name \& row = previous/spelling <> name \& row = fol_zero/g'
cp "$site/tables.miz" "$file"
{ echo 'import formal.fol.syntax, .rows, .tables;'; cat "$claim"; } > "src/$P/usehit.miz"
probe across imported "$mod.usehit" checker.definition.citation "loaded $mod.usehit"

# Isolate the two package stops, keeping all preceding declarations.
cp -r "$W/ordinary" "$W/cuts"
cd "$W/cuts"
file=src/foundation/collection_lemmas.miz
original="$root/formal/foundation/collection_lemmas.miz"
sed '/^open theorem PlanPairInjective:/,$d' "$original" > "$file"
probe closed imported foundation.collection_lemmas success ea7071370599752841d5ed5da156c5e335d1868ff1157faeb2a1b3ee9eba8077
sed '/^open theorem PlanGraphLookup:/,$d' "$original" > "$file"
probe pair-open imported foundation.collection_lemmas subset.source.unsupported_or_inconsistent 'loaded foundation.collection_lemmas'
sed '/^open theorem PlanPairInjective:/,$d' "$original" > "$file"
sed -n '/^open theorem PlanPairInjective:/,+1p' "$original" | sed 's/^open //;s/b = d$/b = d by FolPairDef;/' >> "$file"
probe pair-by imported foundation.collection_lemmas kernel.theorem.unproved 'loaded foundation.collection_lemmas' 'collected 101'
head -n12 "$root/formal/source/parsing.miz" > src/source/parsing.miz
probe add-only imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 191'
sed 's/func PcAddDef: pc_add(a, b)/func Total: total(a, b)/;s/lib_nat_add(a, b, it)/it = a/' src/source/parsing.miz > src/source/total.miz
probe total imported source.total kernel.definition.existence 'loaded source.total' 'collected 191'

cd "$W/arith"
name=append
count=266
file="src/$P/append.miz"
claim="$site/comparison/addition.miz"
cp "$site"/{occurrences,append}.miz "src/$P/"
cat "$claim" >> "$file"
probe traces imported "$mod.append" success 5a6107fd167567aa52219085e0403f00fe6e2345d8acdb2bdd422e9c4cdc1a01
negative no-trace '/^theorem AtZero:/,$s/ by PilotTraceZero;/;/'
negative wrong-fallback 's/r = fol_zero \& (outcome/r = a \& (outcome/'
negative wrong-natural 's/r = a \& (outcome/r = fol_zero \& (outcome/'

source "$site/comparison/anchor.sh"
