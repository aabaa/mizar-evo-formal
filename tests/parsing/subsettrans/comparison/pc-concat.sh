# Sourced by imports.sh for proof-checks.sh --pilot-pc-concat (#60).
export LC_ALL=C
[[ $(cat "$W/processor.rev") = 555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4 ]]
sha256sum "$W"/{processor,probe,unit}/Cargo.lock
format=indexed
parser=$root/formal/source/parsing.miz
proof=$root/$P/comparison/pc_concat.miz
entry=src/source/parsing.miz
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$W/unit/src/")

# Combine the #111 and #113 prerequisites once, in source order, so
# private helpers remain in scope. No open plans or pending parsing functors.
{
  sed -n '177,180p' "$parser"
  sed -n '315,336p;338,373p;414,453p;551,565p' "$root/$P/append.miz"
  sed -n '11,189p;198,715p;1258,1284p' "$root/$P/singleton.miz"
  cat "$root/$P/comparison/"{nat_add,pc_length}.miz
} > "$W/lemmas"
{
  sed -n '8,14p;24,27p;172,235p' src/fol/syntax.miz
  sed -n '6,15p' src/foundation/integers.miz
  sed -n '57,66p' src/foundation/collections.miz
  sed -n '263,267p' src/source/syntax.miz
  cat "$W/lemmas"
} > "$W/local-prefix"
{ head -5 "$parser"; cat "$W/lemmas"; } > "$W/linked-prefix"

bridge=$root/$P/comparison/pc_concat_at_length.miz
sed -n '181,185p' "$parser" > "$W/length"
sed -n '193,198p' "$parser" > "$W/concat"
if grep -Eq '^(open |assumed |conditional )|pc_(add|length|concat)\(|Pc(Add|Length|Concat)Def:' \
    "$W/local-prefix" "$W/linked-prefix" "$proof"; then exit 1; fi
if grep -Eq '^(open |assumed |conditional )|pc_concat\(|PcConcatDef:' "$bridge"; then exit 1; fi

# Check the relational bodies and the admission-dependent statements
# against the original bytes. These comparisons produce no proof input.
sed -n '184s/\bit\b/n/gp' "$parser" | cmp - <(grep -A1 'private pred ConcatLengthDef:' "$proof" | tail -1)
sed -n '196,197{s/pc_length(A)/n/g;s/pc_length(B)/m/g;s/\bit\b/U/g;p;}' "$parser" |
  cmp - <(grep -A2 'private pred ConcatResultDef:' "$proof" | tail -2)
concat_statement() {
  local line
  line=$(grep -nFx "$1" "$2" | cut -d: -f1)
  [[ $line =~ ^[1-9][0-9]*$ ]]  # Reject multiple matches as well.
  sed -n "$((line+1)),$((line+3))p" "$2" > "$3"
  [[ $(wc -l < "$3") = 3 && $(grep -c '[^[:space:]]' "$3") = 3 ]]
  if [[ $2 = "$proof" ]]; then
    [[ $(sed -n "$((line+4))p" "$2") = proof ]]
  fi
}
concat_statement 'open theorem PlanConcatExistsUnique:' "$root/formal/foundation/collection_lemmas.miz" "$W/concat-plan"
concat_statement 'theorem ConcatExistsUnique:' "$proof" "$W/concat-proof"
[[ $(sed -n '3p' "$W/concat-plan") = *';' ]]
sed '3s/;$//' "$W/concat-plan" | cmp - "$W/concat-proof"
body=$(sed -n '4,5{s/^    //;s/;$//;p;}' "$W/concat")
{
  echo '  for A, B being set holds'
  echo '    ex U being set st'
  echo "${body//it/U}" | sed 's/^/      /'
  echo '  for A, B, U, V being set st'
  echo "${body//it/U}) &" | sed '1s/^/    (/;2s/^/      /'
  echo "${body//it/V})" | sed '1s/^/    (/;2s/^/      /'
  echo '  holds U = V'
} > "$W/goals"
sed -n '/^theorem PcConcatAtLengthExistence:/,/^proof$/p; /^theorem PcConcatAtLengthUniqueness:/,/^  by /p' "$bridge" |
  sed '/^theorem /d; /^proof$/d; /^  by /d' | cmp - "$W/goals"
sed -e '1c\  for A, n, B, m being set st concat_length(A, n) \& concat_length(B, m) holds' \
    -e '5c\  for A, n, B, m, U, V being set st' \
    -e 's/pc_length(A)/n/g;s/pc_length(B)/m/g' "$W/goals" |
  cmp - <(sed -n '/^theorem PcConcatExistence:/,/^proof$/p; /^theorem PcConcatUniqueness:/,/^proof$/p' "$proof" |
    sed '/^theorem /d; /^proof$/d')

# Retain every staged input and stream even when an expectation changes.
out=$W/pc-concat
mkdir "$out"
capture() {
  local id=$1 path=$2 rc=0
  shift 2
  cp "$path" "$out/$id.miz"
  printf '%s %s\n' "$id" "$*" >> "$out/commands"
  "$W/target/debug/$1" "${@:2}" > "$out/$id.out" 2> "$out/$id.err" || rc=$?
  echo "$rc" > "$out/$id.status"
  echo "$id ($rc)"
  cat "$out/$id.err"
}
both() {
  local id=$1
  shift
  cat "$W/local-prefix" "$@" > src/sample.miz
  cat "$W/linked-prefix" "$@" > "$entry"
  capture "$id-local" src/sample.miz direct sample "$format"
  capture "$id-linked" "$entry" imported source.parsing "$format"
}
both proof "$proof"
control() {
  sed "$2" "$proof" > "$W/mutation"
  if cmp -s "$proof" "$W/mutation"; then exit 1; fi
  both "$1" "$W/mutation"
}
control wrong-step 's/take i, c, pilot_succ(c);/take i, c, c;/'
control no-push 's/take pilot_push(U, c, t), pilot_succ(c);/take U, pilot_succ(c);/'
control no-left 's/by New, Sum, Cover, Left, Right,/by New, Sum, Cover, Right,/'
control no-right 's/by New, Sum, Cover, Left, Right,/by New, Sum, Cover, Left,/'
control wrong-length '/^theorem ConcatRealize:/,/^end;$/s/take c;/take n;/'
control no-cover 's/Cover: (lib_nat_add(n, m, c) \& concat_cover(n, m, c))/Cover: (lib_nat_add(n, m, c))/'
control wrong-default '/^theorem ConcatTotal:/,/^end;$/s/take fol_zero;/take fol_one;/'
control no-measurement 's/by PcLengthExistence;/by PcSequenceDef;/'
control no-alignment 's/by Other, Left, Right;/by Other, Left;/'
control unequal '/^theorem PcConcatRelUniqueness:/,/^proof$/s/holds U = V/holds U <> V/'
control unguarded-sum '/^theorem PcConcatLength:/,/^proof$/s/pc_sequence(A) \& pc_sequence(B) \& lib_nat_add/lib_nat_add/'
control bad-left 's/^  concat_rel({fol_zero}, fol_zero, fol_zero)/  concat_rel({fol_zero}, fol_zero, fol_one)/'
control bad-right 's/^  concat_rel(fol_zero, {fol_zero}, fol_zero)/  concat_rel(fol_zero, {fol_zero}, fol_one)/'
control bad-both 's/^  concat_rel({fol_zero}, {fol_zero}, fol_zero)/  concat_rel({fol_zero}, {fol_zero}, fol_one)/'

# The shortest actual dependency chain. Change only the suffix.
both length "$proof" "$W/length"
both pair "$proof" "$W/length" "$W/concat"
both bridge "$proof" "$W/length" "$bridge" "$W/concat"
head -12 "$parser" > "$entry"
capture first-linked "$entry" imported source.parsing "$format"
head -198 "$parser" > "$entry"
capture ordered-linked "$entry" imported source.parsing "$format"
(cd "$out" && sha256sum commands *.miz *.out *.err *.status > SHA256SUMS)

# Validate after capture. No early refusal earns theorem credit.
cd "$out"
[[ $(wc -l < commands) = 38 ]]
refused() {
  local id=$1
  [[ $(cat "$id.status") = 1 ]]
  printf 'Error: "%s"\n' "$2" | cmp - "$id.err"
  {
    if [[ $id = *-linked ]]; then echo 'loaded source.parsing'; fi
    echo "collected $3"
  } | cmp - "$id.out"
}
for side in local linked; do
  id=proof-$side
  [[ $(cat "$id.status") = 0 && ! -s $id.err ]]
  if [[ $side = local ]]; then
    n=132
    grep -Fxq "checked $n" "$id.out"
  else
    n=308
    grep -Fxq 'loaded source.parsing' "$id.out"
    grep -q '^kernel 1 ' "$id.out"
    grep -Fxq 'registration views 0' "$id.out"
    grep -q '^307 source.parsing .*name=PcConcatDefaults:' "$id.out"
  fi
  grep -Fxq "collected $n" "$id.out"
  for name in PcLengthExistence PcLengthUniqueness ConcatExistsUnique PcConcatExistence \
      PcConcatUniqueness PcConcatRelExistence PcConcatRelUniqueness PcConcatLength PcConcatDefaults; do
    grep -Fq "name=$name:" "$id.out"
  done
  for case_id in wrong-step no-push no-left no-right wrong-length no-cover wrong-default \
      no-measurement no-alignment unequal unguarded-sum bad-left bad-right bad-both; do
    refused "$case_id-$side" kernel.theorem.unproved "$n"
  done
  refused length-$side kernel.definition.existence "$((n+1))"
  refused pair-$side kernel.definition.existence "$((n+2))"
  refused bridge-$side kernel.definition.existence "$((n+4))"
done
refused first-linked kernel.definition.existence 191
refused ordered-linked kernel.definition.existence 217
echo '38 observations matched'
