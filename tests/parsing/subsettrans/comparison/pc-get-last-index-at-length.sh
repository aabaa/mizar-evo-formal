# Sourced by imports.sh for --pilot-pc-get-last-index-at-length (#60 R4).
export LC_ALL=C
[[ $(cat "$W/processor.rev") = cfa83548dc72d28801ecbad4877794fb18fc4a76 ]]
sha256sum "$W"/{processor,probe,unit}/Cargo.lock
format=indexed
fixed=ee847da5223de616b3cf008236d0e5589ee7c085
mkdir "$W/fixed"
git -C "$root" archive "$fixed" formal "$P"/{append,singleton}.miz \
  "$P"/comparison/{pc_length,nat_add,pc_get_last_index}.miz | tar -xC "$W/fixed"
parser=$W/fixed/formal/source/parsing.miz
pilot=$W/fixed/$P
bridge=$root/$P/comparison/pc_get_last_index_at_length.miz
entry=src/source/parsing.miz
(cd "$W/fixed/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$W/unit/src/")

# Rebuild the #116 inputs up to LastZeroCases, then admit the length.
{
  sed -n '177,180p' "$parser"
  sed -n '338,373p;414,453p' "$pilot/append.miz"
  sed -n '11,189p;511,517p;1258,1284p' "$pilot/singleton.miz"
  cat "$pilot/comparison/pc_length.miz"
  sed -n '292,296p' "$pilot/singleton.miz"
  sed -n '8,17p;25,113p' "$pilot/comparison/nat_add.miz"
  cat "$pilot/comparison/pc_get_last_index.miz"
} > "$W/measured"
{
  sed -n '8,14p;24,27p;172,235p' src/fol/syntax.miz
  sed -n '263,267p' src/source/syntax.miz
  cat "$W/measured"
} > "$W/local"
{ head -5 "$parser"; cat "$W/measured"; } > "$W/linked"
sed -n '181,185p' "$parser" > "$W/length-def"
sed -n '186,191p' "$parser" > "$W/index-def"
sed '/^end;$/i\  existence by PcLengthExistence;\n  uniqueness by PcLengthUniqueness;' "$W/length-def" > "$W/length"
sed '/^end;$/i\  existence by PcGetLastIndexAtLengthExistence;\n  uniqueness by PcGetLastIndexAtLengthUniqueness;' "$W/index-def" > "$W/index"

for name in length index; do
  sed '/^  existence by /d; /^  uniqueness by /d' "$W/$name" | cmp - "$W/$name-def"
done

# Compare the theorem statements with both guarded branches of the frozen body.
body=$(sed -n '4,5{s/;$//;p;}' "$W/index-def")
{
  echo '  for S being set holds ex x being set st'
  echo "${body//it/x}"
  echo '  for S, x, y being set st'
  echo "${body//it/x}) &" | sed '1s/^    /    (/;2s/^/  /'
  echo "${body//it/y})" | sed '1s/^    /    (/;2s/^/  /'
  echo '  holds x = y'
} > "$W/goals"
sed -n '/^theorem /,/^proof$/p' "$bridge" | sed '/^theorem /d; /^proof$/d' | cmp - "$W/goals"
sed -n '1,/^end;$/p' "$bridge" > "$W/existence"
sed -n '/^theorem PcGetLastIndexAtLengthUniqueness:/,$p' "$bridge" > "$W/uniqueness"
cat > "$W/use" <<'MIZ'
theorem PcGetLastIndexActive:
  for S being set st pc_sequence(S) & S <> fol_zero
  holds fol_successor(pc_get_last_index(S), pc_length(S)) by PcGetLastIndexDef;

theorem PcGetLastIndexDefault:
  for S being set st not pc_sequence(S) or S = fol_zero
  holds pc_get_last_index(S) = fol_zero by PcGetLastIndexDef;
MIZ

# Save the exact entries, including failing variants. The two isolated
# obligations share only their predecessors, never each other's proof.
both() {
  local id=$1
  shift
  cat "$W/local" "$W/length" "$@" > src/sample.miz
  cat "$W/linked" "$W/length" "$@" > "$entry"
  cp src/sample.miz "$W/$id-local.miz"
  cp "$entry" "$W/$id-linked.miz"
  local diagnostic= count
  case "$id" in
    existence)
      probe "$id-local" direct sample success d6b45a72c8081f5586495d12fd00194c3c44c1c84467e83957bd78355972faf8
      probe "$id-linked" imported source.parsing success feacf4abef7d764278adcc4f003a74992a36c86494657b7ca071600a562c23c5 ;;
    uniqueness)
      probe "$id-local" direct sample success 3b7c52be58fee75a6ebb10dc74693d557e3fcca2012f572104d59f9b00ea8c09
      probe "$id-linked" imported source.parsing success e015d6557002b791b645253456c1cca127430a98a8790da0d3983754b79e08aa ;;
    admission)
      probe "$id-local" direct sample success 957090239ab8d0a2c73b210e08a3e003b900a363c802fa4f3aeeed4da239cfd1
      probe "$id-linked" imported source.parsing success 3b2d706e730b233259c0af624979155e6b9d8bcca5b0bb3babdf18b83db24d55 ;;
    use)
      probe "$id-local" direct sample success c71cd5914e04cadf7adbc54cc25b5102f64398f7b3889af4dc3aad44e97b64db
      probe "$id-linked" imported source.parsing success 1f1d0bfc44527a42cc5acec17a1b3af934b9a2725b6fb0ee3e0eba7b39be3d8d ;;
    omit-e|swap-e|swap-both) diagnostic=kernel.definition.existence; count=52 ;;
    omit-u|swap-u) diagnostic=kernel.definition.uniqueness; count=52 ;;
    damage-*) diagnostic=kernel.theorem.unproved; count=50 ;;
    false-*) diagnostic=kernel.theorem.unproved; count=54 ;;
    *) exit 2 ;;
  esac
  if [[ -n $diagnostic ]]; then
    probe "$id-local" direct sample "$diagnostic" "collected $count"
    probe "$id-linked" imported source.parsing "$diagnostic" 'loaded source.parsing' "collected $((count+178))"
  fi
}
both existence "$W/existence"
both uniqueness "$W/uniqueness"
both admission "$bridge" "$W/index"
both use "$bridge" "$W/index" "$W/use"

# Hold the other citation correct so a first failure cannot hide uniqueness.
change() {
  sed "$2" "$1" > "$W/changed"
  if cmp -s "$1" "$W/changed"; then exit 1; fi
}
change "$W/index" '/^  existence /d'
both omit-e "$bridge" "$W/changed"
change "$W/index" '/^  uniqueness /d'
both omit-u "$bridge" "$W/changed"
change "$W/index" 's/AtLengthExistence/AtLengthUniqueness/'
both swap-e "$bridge" "$W/changed"
change "$W/index" 's/AtLengthUniqueness/AtLengthExistence/'
both swap-u "$bridge" "$W/changed"
change "$W/index" '/^  existence /s/AtLengthExistence/AtLengthUniqueness/; /^  uniqueness /s/AtLengthUniqueness/AtLengthExistence/'
both swap-both "$bridge" "$W/changed"
change "$W/existence" 's/take pc_length(S);/take fol_zero;/'
both damage-e "$W/changed"
change "$W/uniqueness" 's/take x;/take fol_zero;/'
both damage-u "$W/changed"
change "$W/use" 's/fol_successor(pc_get_last_index(S), pc_length(S))/pc_get_last_index(S) = fol_zero/'
both false-active "$bridge" "$W/index" "$W/changed"
change "$W/use" 's/= fol_zero by PcGetLastIndexDef;/= fol_one by PcGetLastIndexDef;/'
both false-default "$bridge" "$W/index" "$W/changed"

grep -q '^230 source.parsing .*name=PcGetLastIndexActive:.* \[229\]$' "$W/use-linked.out"
grep -q '^231 source.parsing .*name=PcGetLastIndexDefault:.* \[229\]$' "$W/use-linked.out"
(cd "$W" && sha256sum local linked *-def length index goals use *.miz *.out *.err *.status > SHA256SUMS)
