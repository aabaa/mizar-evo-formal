#!/usr/bin/env bash
# #60. Called from proof-checks.sh --pilot-pc-get in the Formal root.
set -euo pipefail
export LC_ALL=C
W=$(realpath "$1")
[[ $(cat "$W/processor.rev") = 555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4 ]]
out=$W/pc-get
mkdir "$out"
sha256sum "$W"/{processor,probe,unit}/Cargo.lock
P=tests/parsing/subsettrans
parser=formal/source/parsing.miz
cp -r "$W/unit" "$out/package"
src=$out/package/src
mkdir "$src"/{fol,foundation,source}
for f in fol/syntax foundation/{integers,collections,data} source/syntax; do
  cp "formal/$f.miz" "$src/$f.miz"
done

# Local needs just zero, pairing and value. The linked entry keeps the
# full original imports. Neither path needs any earlier parsing functor.
sed -n '8,10p;24,27p;213,217p' formal/fol/syntax.miz > "$out/basis"
head -5 "$parser" > "$out/imports"
sed -n '169,176p' "$parser" > "$out/definition"
{
  sed -n '11,15p' "$P/singleton.miz"
  sed -n '102,105p' "$P/leaves.miz"
  cat "$P/comparison/pc_get.miz"
} > "$out/proof"
cd "$out"
echo 'b86ac0b2321e59de15bfec90f70fc65e5c46edafa72d23a7563945a8f5b88b64  definition' | sha256sum -c -
if grep -Eq '^(open |assumed |conditional |import )|pc_get\(|PcGetDef:' basis proof; then exit 1; fi

# Compare the two complete goals against the unchanged source, with
# exactly the three result substitutions and the original set domains.
body=$(sed -n '4,7{s/^/  /;s/;$//;p;}' definition)
{
  echo '  for R, k being set holds'
  echo '    (ex z being set st'
  echo "${body//it/z}) &"
  echo '    (for x, y being set st'
  echo "${body//it/x}) &" | sed '1s/^      /      (/'
  echo "${body//it/y})" | sed '1s/^      /      (/'
  echo '    holds x = y)'
} > goals
sed -n '/^theorem PcGetObligations:$/,/^proof$/p' proof | sed '1d;$d' | cmp - goals

observe() {
  local id=$1 rc=0
  shift
  printf '%s %s\n' "$id" "$*" >> commands
  (cd package && "$W/target/debug/$1" "${@:2}") > "$id.out" 2> "$id.err" || rc=$?
  echo "$rc" > "$id.status"
  echo "$id ($rc)"
  cat "$id.err"
}
both() {
  cat basis "$2" > "$src/sample.miz"
  cat imports "$2" > "$src/source/lookup.miz"
  observe "$1-local" direct
  observe "$1-linked" imported source.lookup indexed
}

# O §§10.3.2–3 and 16.6.1. Check the pre-declaration proofs first.
both proof proof
negative() {
  sed "$2" proof > "$1.miz"
  if cmp -s proof "$1.miz"; then exit 1; fi
  both "$1" "$1.miz"
}
negative wrong-row '/^theorem GetSingle:/,/^end;$/s/take a;/take k;/'
negative equal-pair 's/take v, a;/take v, v;/'
negative wrong-missing '/^theorem GetMissing:/,/^  by /s/get_exact(R, k, fol_zero)/get_exact(R, k, k)/'
negative wrong-conflict '/^theorem GetConflicting:/,/^end;$/s/take fol_zero;/take k;/'
negative one-row 's/by All, Rows, Left, Right;/by All, Rows, Left;/'
negative no-single 's/by Single, Default;/by Default;/'
negative no-missing 's/by Missing, Conflicting, Bad;/by Conflicting, Bad;/'
negative no-conflict 's/by Missing, Conflicting, Bad;/by Missing, Bad;/'
negative one-candidate 's/by Both, Answer, Left, Right;/by Both, Answer, Left;/'
negative false-uniqueness '/^theorem PcGetObligations:/,/^proof$/s/holds x = y)/holds x <> y)/'

# Same statement, one unfolding step instead of two. This tests proof
# support on this revision, not the truth of the obligation.
negative direct-unfold '/^  Expanded: /,$c\  thus thesis by AtKey, GetSolvedDef, GetResultDef, GetReturnsDef, PilotHasDef, GetEqualDef, GetConflictDef;\nend;'

# Restore the positive producer. Compare the actual declaration with and
# without its proved prerequisite, then add just the two citations.
cat imports proof > "$src/source/lookup.miz"
sed '/^end;$/i\  existence by PcGetObligations;\n  uniqueness by PcGetObligations;' definition > cited
for stage in bare prior cited; do
  body=definition
  if [[ $stage = cited ]]; then body=cited; fi
  cp basis "$src/sample.miz"
  cp imports "$src/source/parsing.miz"
  if [[ $stage != bare ]]; then
    cat proof >> "$src/sample.miz"
    echo 'import .lookup;' >> "$src/source/parsing.miz"
  fi
  cat "$body" >> "$src/sample.miz"
  cat "$body" >> "$src/source/parsing.miz"
  observe "$stage-local" direct
  observe "$stage-linked" imported source.parsing indexed
done

sha256sum basis imports definition cited proof goals *.miz commands *.out *.err *.status > SHA256SUMS
wc -l commands
# Validate the recorded streams separately from capture.
[[ $(wc -l < commands) = 30 ]]
for side in local linked; do
  id=proof-$side
  [[ $(cat "$id.status") = 0 && ! -s $id.err ]]
  if [[ $side = local ]]; then
    n=19
    grep -Fxq "checked $n" "$id.out"
  else
    n=206
    grep -Fxq 'loaded source.lookup' "$id.out"
    grep -q '^kernel 1 ' "$id.out"
    grep -Fxq 'registration views 0' "$id.out"
    grep -q '^205 source.lookup .*name=PcGetObligations:' "$id.out"
  fi
  grep -Fxq "collected $n" "$id.out"
  for label in GetSingle GetMissing GetConflicting GetCases PcGetObligations; do
    grep -Fq "name=$label:" "$id.out"
  done
done
refused() {
  [[ $(cat "$1.status") = 1 ]]
  printf 'Error: "%s"\n' "$2" | cmp - "$1.err"
  if [[ $3 = 0 ]]; then
    [[ ! -s $1.out ]]
  else
    grep -Fxq "collected $3" "$1.out"
  fi
}
for input in *.miz; do
  refused "${input%.miz}-local" kernel.theorem.unproved 19
  refused "${input%.miz}-linked" kernel.theorem.unproved 206
done
refused bare-local kernel.definition.existence 4
refused bare-linked kernel.definition.existence 191
refused prior-local kernel.definition.existence 20
refused prior-linked kernel.definition.existence 207
refused cited-local subset.source.unsupported_or_inconsistent 0
refused cited-linked 'load: declaration.unsupported-notation' 0
