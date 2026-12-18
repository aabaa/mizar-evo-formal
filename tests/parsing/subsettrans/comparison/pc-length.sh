# Sourced by imports.sh for proof-checks.sh --pilot-pc-length (#60).
export LC_ALL=C
sha256sum "$W"/{processor,probe,unit}/Cargo.lock

# O §§10.3.2, 16.6.1. Keep PcSequenceDef, with no earlier implicit
# operations. Recheck the selected lemmas with their private definitions.
format=indexed
parser=$root/formal/source/parsing.miz
proof=$root/$P/comparison/pc_length.miz
entry=src/source/parsing.miz
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$W/unit/src/")
{
  sed -n '177,180p' "$parser"
  sed -n '338,373p;414,453p' "$root/$P/append.miz"
  sed -n '11,189p;511,517p;1258,1284p' "$root/$P/singleton.miz"
} > "$W/lemmas"
{
  sed -n '8,14p;24,27p;172,235p' src/fol/syntax.miz
  sed -n '263,267p' src/source/syntax.miz
  cat "$W/lemmas"
} > "$W/local-prefix"
{ head -5 "$parser"; cat "$W/lemmas"; } > "$W/linked-prefix"
cat "$W/local-prefix" "$proof" > src/sample.miz
cat "$W/linked-prefix" "$proof" > "$entry"
if grep -Eq '^(open |assumed |conditional )|pc_length\(|PcLengthDef:' src/sample.miz "$entry"; then exit 1; fi

# Compare the two closed statements to the source, including both guards
# and the result types. No equations for the pending functor are in scope.
sed -n '181,185p' "$parser" > "$W/definition"
body=$(sed -n '184s/^    \(.*\);$/\1/p' "$parser")
{
  echo '  for S being set holds ex n being set st'
  echo "    ${body//it/n}"
  echo '  for S, x, y being set st'
  echo "    (${body//it/x}) &"
  echo "    (${body//it/y})"
  echo '  holds x = y'
} > "$W/goals"
sed -n '/^theorem PcLengthExistence:$/,/^proof$/p; /^theorem PcLengthUniqueness:$/,/^proof$/p' "$proof" |
  sed '/^theorem /d; /^proof$/d' | cmp - "$W/goals"

cp src/sample.miz "$W/local.miz"
cp "$entry" "$W/linked.miz"
probe local direct sample success b3e84c3eedc23923a4114b3ba5986dadc8bd38f971ed1b064f81e6c79474f3e2
probe linked imported source.parsing success 0ea599803b02f71fc79cee6d2700b85aebf12ec7d5bcbdc9d770b421fe9c752f
grep -Fxq 'checked 31' "$W/local.out"
grep -Fxq 'collected 209' "$W/linked.out"
grep -q '^205 source.parsing .*name=PcLengthExistence:' "$W/linked.out"
grep -q '^206 source.parsing .*name=PcLengthUniqueness:' "$W/linked.out"

# Change one step or boundary claim, preserving collection on both paths.
control() {
  local id=$1
  sed "$2" "$proof" > "$W/$id.miz"
  if cmp -s "$proof" "$W/$id.miz"; then exit 1; fi
  cat "$W/local-prefix" "$W/$id.miz" > src/sample.miz
  cat "$W/linked-prefix" "$W/$id.miz" > "$entry"
  probe "$id-local" direct sample kernel.theorem.unproved 'collected 31'
  probe "$id-linked" imported source.parsing kernel.theorem.unproved 'loaded source.parsing' 'collected 209'
}
control no-exact 's/by PilotExactDomain;/by PcSequenceDef;/'
control no-second-keys 's/by Data, Left, Right;/by Data, Left;/'
control wrong-length '/^theorem PcLengthExistence:/,/^end;$/s/take n;/take fol_zero;/'
control wrong-default '/^theorem PcLengthExistence:/,/^end;$/s/take fol_zero;/take fol_one;/'
control no-sequence 's/by Present, Outside;/by Outside;/'
control no-default 's/by Present, Outside;/by Present;/'
control no-uniqueness 's/by PcSequenceLengthUnique;/by PcSequenceDef;/'
control wrong-common '/^theorem PcLengthUniqueness:/,/^end;$/s/take fol_zero;/take fol_one;/'
control empty-is-invalid 's/^  pc_sequence(fol_zero) \&/  not pc_sequence(fol_zero) \&/'
control junk-is-valid 's/ \& not pc_sequence({fol_zero})$/ \& pc_sequence({fol_zero})/'

# Restore both positives and add exactly the original declaration.
cat "$W/local.miz" "$W/definition" > src/sample.miz
cat "$W/linked.miz" "$W/definition" > "$entry"
probe body-local direct sample kernel.definition.existence 'collected 32'
probe body-linked imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 210'

# O §10.6. Keep the same body and cite both results explicitly.
sed '/^end;$/i\  existence by PcLengthExistence;\n  uniqueness by PcLengthUniqueness;' "$W/definition" > "$W/cited"
cat "$W/local.miz" "$W/cited" > src/sample.miz
cat "$W/linked.miz" "$W/cited" > "$entry"
probe cited-local direct sample subset.source.unsupported_or_inconsistent
probe cited-linked imported source.parsing 'load: declaration.unsupported-notation'
(cd "$W" && sha256sum *.miz *-prefix definition cited goals *.out *.err *.status > SHA256SUMS)
