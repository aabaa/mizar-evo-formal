# Sourced by imports.sh for proof-checks.sh --pilot-pc-get-last-index (#60).
export LC_ALL=C
[[ $(cat "$W/processor.rev") = 555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4 ]]
sha256sum "$W"/{processor,probe,unit}/Cargo.lock
format=indexed
parser=$root/formal/source/parsing.miz
proof=$root/$P/comparison/pc_get_last_index.miz
entry=src/source/parsing.miz
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$W/unit/src/")

# Keep both complete #113 inputs as prefixes. Recheck every proof in
# scope, including AddMember and AddPredecessor with private dependencies.
{
  sed -n '177,180p' "$parser"
  sed -n '338,373p;414,453p' "$root/$P/append.miz"
  sed -n '11,189p;511,517p;1258,1284p' "$root/$P/singleton.miz"
  cat "$root/$P/comparison/pc_length.miz"
} > "$W/length"
{
  sed -n '8,14p;24,27p;172,235p' src/fol/syntax.miz
  sed -n '263,267p' src/source/syntax.miz
  cat "$W/length"
} > "$W/local-length"
{ head -5 "$parser"; cat "$W/length"; } > "$W/linked-length"
sed -n '181,185p' "$parser" > "$W/length-def"
sed -n '186,191p' "$parser" > "$W/index-def"
(cd "$W" && sha256sum -c - <<'HASHES'
78e6bca6522ebe46c4de86863ac6b4d44d37adc5ab4c4ff99d2bc63869a75935  local-length
de5f3d7b8b73db4448d52ad6e523256fec7f79162a0b5e4aa65648fb48ea8392  linked-length
c69e4230256b8069e5328c7c13728dbe5c07f96d9609ce531ad9eef4b29e9dc2  length-def
757d228186bf56ca5c41883b0712fb45399ae718f55eae408cfa41c8ea3cd0ff  index-def
HASHES
)
{
  sed -n '292,296p' "$root/$P/singleton.miz"
  sed -n '8,17p;25,113p' "$root/$P/comparison/nat_add.miz"
} > "$W/order"
for side in local linked; do
  cat "$W/$side-length" "$W/order" > "$W/$side-prefix"
  cat "$W/$side-prefix" "$proof" > "$W/$side.miz"
done
if grep -Eq '^(open |assumed |conditional )|pc_(length|get_last_index)\(|Pc(Length|GetLastIndex)Def:' "$W"/{local,linked}.miz; then exit 1; fi

# O §§10.3.2–3, 16.6.1. Check the entire relational statements against
# the two bodies. Each candidate uses its own proposed length.
length=$(sed -n '4s/^    \(.*\);$/\1/p' "$W/length-def")
index=$(sed -n '4,5{s/^/  /;s/;$//;p;}' "$W/index-def")
left=${index//pc_length(S)/n}
right=${index//pc_length(S)/m}
{
  echo '  for S being set holds ex n being set st'
  echo "    (${length//it/n}) &"
  echo '    (ex x being set st'
  echo "${left//it/x})"
  echo '  for S, n, m, x, y being set st'
  echo "    (${length//it/n}) &"
  echo "    (${length//it/m}) &"
  echo "${left//it/x}) &" | sed '1s/^      /    (/'
  echo "${right//it/y})" | sed '1s/^      /    (/'
  echo '  holds n = m & x = y'
} > "$W/goals"
sed -n '/^theorem PcGetLastIndexExistence:$/,/^proof$/p; /^theorem PcGetLastIndexUniqueness:$/,/^proof$/p' "$proof" |
  sed '/^theorem /d; /^proof$/d' | cmp - "$W/goals"

# Check the two routes separately with the shared transcript checks.
inputs() {
  local id=$1
  shift
  cat "$W/local-prefix" "$@" > src/sample.miz
  cat "$W/linked-prefix" "$@" > "$entry"
  sha256sum src/sample.miz "$entry" | sed "1s|  .*|  $id-local|;2s|  .*|  $id-linked|" >> "$W/inputs"
}
inputs proof "$proof"
probe proof-local direct sample success 22b34eb2ec5992c38aa8771bf351b110b2a390f4a83582dcde50cffc000b2241
probe proof-linked imported source.parsing success 0baf3f0059f30ce24e0383c4f0e15cfa7c440524c387cfbecf57884538067087
grep -Fxq 'checked 48' "$W/proof-local.out"
grep -Fxq 'collected 226' "$W/proof-linked.out"
grep -q '^223 source.parsing .*name=PcGetLastIndexExistence:' "$W/proof-linked.out"
grep -q '^224 source.parsing .*name=PcGetLastIndexUniqueness:' "$W/proof-linked.out"

negative() {
  sed "$2" "$proof" > "$W/$1.miz"
  if cmp -s "$proof" "$W/$1.miz"; then exit 1; fi
  inputs "$1" "$W/$1.miz"
  probe "$1-local" direct sample kernel.theorem.unproved 'collected 48'
  probe "$1-linked" imported source.parsing kernel.theorem.unproved 'loaded source.parsing' 'collected 226'
}
negative no-positive 's/by LastPositive;/by PcSequenceDef;/'
negative no-predecessor 's/by AddPredecessor;/by AddMember;/'
negative past-end 's/take h;/take n;/'
negative no-active 's/by Length, Active, Default;/by Length, Default;/'
negative no-default 's/by Length, Active, Default;/by Length, Active;/'
negative wrong-default '/^theorem LastAtLength:/,/^end;$/s/take fol_zero;/take fol_one;/'
negative no-length 's/by PcLengthExistence;/by PcSequenceDef;/'
negative no-length-equality 's/by PcLengthUniqueness;/by PcSequenceDef;/'
negative no-index-equality 's/by LastPredecessorUnique;/by LastPositive;/'
negative wrong-empty '/^theorem LastZeroCases:$/,/^proof$/s/last_result(fol_zero, fol_zero, fol_zero)/last_result(fol_zero, fol_zero, fol_one)/'
negative wrong-junk '/^theorem LastZeroCases:$/,/^proof$/s/last_result({fol_zero}, fol_zero, fol_zero)/last_result({fol_zero}, fol_zero, fol_one)/'
negative wrong-single '/^theorem LastZeroCases:$/,/^proof$/s/last_result(src_seq1(fol_zero), fol_one, fol_zero)/last_result(src_seq1(fol_zero), fol_one, fol_one)/'

# Restore the proofs. Locate the first refusal by adding just PcLengthDef
# before adding the unchanged PcGetLastIndexDef in its original order.
inputs length "$proof" "$W/length-def"
probe length-local direct sample kernel.definition.existence 'collected 49'
probe length-linked imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 227'
inputs actual "$proof" "$W/length-def" "$W/index-def"
probe actual-local direct sample kernel.definition.existence 'collected 50'
probe actual-linked imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 228'
(cd "$W" && sha256sum *-length *-def *-prefix order goals inputs *.miz *.out *.err *.status > SHA256SUMS)
