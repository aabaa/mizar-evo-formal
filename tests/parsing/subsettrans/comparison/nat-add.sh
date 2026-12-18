#!/usr/bin/env bash
# #60 D4. Called from proof-checks.sh --pilot-nat-add, in the Formal root.
set -euo pipefail
export LC_ALL=C
W=$(realpath "$1")
[[ $(cat "$W/processor.rev") = 555ad25653fbd1ee039b1020b8c5c0fbda5bb5c4 ]]
P=tests/parsing/subsettrans
F=$PWD
D=$F/$P/comparison
out=$W/d4
mkdir "$out"
sha256sum "$W"/{processor,probe,unit}/Cargo.lock
observe() {
  local id=$1 bin=$2 rc=0
  shift 2
  printf '%s %s %s\n' "$id" "$bin" "$*" >> "$out/commands"
  "$W/target/debug/$bin" "$@" > "$out/$id.out" 2> "$out/$id.err" || rc=$?
  echo "$rc" > "$out/$id.status"
  echo "$id ($rc)"
  cat "$out/$id.err"
  if ((rc)); then
    [[ $rc = 1 && -s $out/$id.err ]]
  else
    [[ ! -s $out/$id.err ]]
    if [[ $bin = application ]]; then grep -Fxq 'release accepted' "$out/$id.out"; fi
  fi
}
reject() {
  [[ $(cat "$out/$1.status") = 1 ]]
  printf 'Error: "%s"\n' "$2" | cmp - "$out/$1.err"
}
checked() {
  [[ $(cat "$out/$1.status") = 0 ]]
  grep -Fxq "collected $2" "$out/$1.out"
  if [[ $1 = local ]]; then
    grep -Fxq "checked $2" "$out/$1.out"
  else
    grep -q '^kernel 1 ' "$out/$1.out"
    grep -Fxq 'registration views 0' "$out/$1.out"
  fi
}

# Preserve the exact 11/12 contrast and point call from stops.sh.
cp -r "$W/unit" "$out/small"
cd "$out/small"
parser=$F/formal/source/parsing.miz
{
  sed -n '8,10p;24,27p;172,235p' "$F/formal/fol/syntax.miz"
  sed -n '6,15p' "$F/formal/foundation/integers.miz"
} > src/basis.miz
cp src/basis.miz src/first.miz
sed -n '7,12p' "$parser" >> src/first.miz
sha256sum -c - <<'HASHES'
eb1a26024ccaf13a1082bac7e1a83ab571d4cc02fdf6ac8947ccc30bd477256c  src/basis.miz
747aff36326a20d22eec26d8cef413f039fe39d5c97d66e92dfa91a4db1aa13e  src/first.miz
HASHES
observe basis imported basis indexed
checked basis 11
observe first imported first indexed
grep -Fxq 'collected 12' "$out/first.out"
reject first kernel.definition.existence
mkdir -p "src/$P"
sed -n '/^import formal.first;/,/^end;$/p' "$D/stops.sh" > "src/$P/point.miz"
mod=tests.parsing.subsettrans
observe call application "$mod.point" 112
reject call kernel.definition.existence

# Keep private prerequisites in one arithmetic module. No test imports,
# open plans, later parsing operations or copied proof receipts.
{
  sed -n '315,336p;551,565p' "$F/$P/append.miz"
  sed -n '11,189p;198,715p' "$F/$P/singleton.miz"
  cat "$D/nat_add.miz"
} > "$out/lemmas"
{
  cat src/basis.miz
  sed -n '12,14p' "$F/formal/fol/syntax.miz"
  sed -n '263,267p' "$F/formal/source/syntax.miz"
  cat "$out/lemmas"
} > "$out/positive"
if grep -Eq '^open |^import |pc_add\(|PcAddDef:|PlanNaturalAddition' "$out/positive"; then exit 1; fi
cp "$out/positive" src/sample.miz
observe local direct
checked local 77
grep -q 'name=PcAddUniqueness:' "$out/local.out"

# Mutate the proof, keeping all declarations and both statements in scope.
negative() {
  local id=$1
  sed "$2" "$out/positive" > src/sample.miz
  if cmp -s "$out/positive" src/sample.miz; then exit 1; fi
  cp src/sample.miz "$out/$id.miz"
  observe "$id" direct
  grep -Fxq 'collected 77' "$out/$id.out"
  reject "$id" kernel.theorem.unproved
}
negative wrong-start 's/take src_seq1(a), a;/take src_seq1(fol_zero), a;/'
negative wrong-step 's/take n, c, pilot_succ(c);/take n, c, c;/'
negative wrong-trace 's/take pilot_push(D, n, pilot_succ(c)), pilot_succ(c);/take D, pilot_succ(c);/'
negative wrong-agreement '/^theorem AddAgreeStep:/,/^end;$/s/take pilot_succ(v);/take v;/'
negative no-second-trace 's/by AddTwoTraces;/by AddCanonical;/'
negative wrong-fallback '/^theorem AddFallback:/,/^end;$/s/take fol_zero;/take fol_one;/'
negative no-natural '/^theorem PcAddExistence:/,/^end;$/s/by Cases, Natural, Outside;/by Cases, Outside;/'
negative no-uniqueness '/^theorem PcAddUniqueness:/,/^end;$/s/by AddUniqueness;/by LibNatAddDef;/'
cp "$out/positive" src/sample.miz

# O §§10.3.2, 16.6.1. Retain the exact defining formula. Compare the
# declaration alone, its predecessors alone and the explicit citations.
sed '12i\  existence by PcAddExistence;\n  uniqueness by PcAddUniqueness;' "$parser" > "$out/cited"
sed -n '7,14p' "$out/cited" >> src/sample.miz
observe cited-local direct
cp -r "$out/small" "$out/with-clauses"
cd "$out/with-clauses"
cp src/sample.miz src/first.miz
observe cited-call application "$mod.point" 112

# Rebuild each original graph from its own Git objects.
stage() {
  local gen=$1 rev=$2 digest=$3 path rel
  cp -r "$W/strict" "$out/$gen"
  cd "$out/$gen"
  touch "src/$P/binding.miz"
  if [[ $gen != 106 ]]; then touch "src/$P/singleton.miz"; fi
  for path in src/{fol,foundation,source,"$P"}/*.miz; do
    rel=formal/${path#src/}
    if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
    git -C "$F" show "$rev:$rel" > "$path"
  done
  find . -type f -print0 | sort -z | xargs -0 sha256sum > "$out/$gen.files"
  echo "$digest  $out/$gen.files" | sha256sum -c -
}
stage 106 58de8b751b66fa52e276261871373667543d0661 7d880c5f1b53591eb7f781f4817b2408ed1b596ec158b1f543dbe1d07a0aea7d
stage 107 28eeb8c20c666a2ede8099c2ada5d26ded3ab613 df853b9ad9406be12a6d002decc6f2f8680a3869fe84c6f5f23264cee48d5e98
stage 108 8c8a752f3a54ebe78d6c2cfd46e4b9b2ac8c69bf a09dbc0b63176da1df62116e34a497809074f483d7aa6bb846c02816abb2e59f

cp -r "$out/108" "$out/prefix"
cd "$out/prefix"
entry=src/source/parsing.miz
observe syntax imported source.syntax indexed
checked syntax 190
head -12 "$parser" > "$entry"
observe original imported source.parsing indexed
grep -Fxq 'collected 191' "$out/original.out"
reject original kernel.definition.existence
{ head -6 "$parser"; cat "$out/lemmas"; } > src/source/addition.miz
observe linked imported source.addition indexed
checked linked 254
grep -Eq '^253 source.addition .*name=PcAddUniqueness:' "$out/linked.out"
sed -i '6iimport .addition;' "$entry"
observe prior imported source.parsing indexed
grep -Fxq 'collected 255' "$out/prior.out"
reject prior kernel.definition.existence
sed '6iimport .addition;' "$out/cited" > "$out/parsing.miz"
head -15 "$out/parsing.miz" > "$entry"
observe cited-linked imported source.parsing indexed

# Isolate the six later implicit declarations. Only these scratch copies
# substitute zero for preceding implicit bodies. Keep the current one intact.
cp "$parser" "$out/cut"
for spec in PcAddDef:7:12 PcLeftDef:155:161 PcRightDef:162:168 PcGetDef:169:176 \
            PcLengthDef:181:185 PcGetLastIndexDef:186:191 PcConcatDef:193:198; do
  IFS=: read -r name start end <<< "$spec"
  if [[ $name != PcAddDef ]]; then
    head -n "$((start-1))" "$out/cut" > "$entry"
    observe "before-$name" imported source.parsing indexed
    [[ $(cat "$out/before-$name.status") = 0 ]]
    sed -n "${start},${end}p" "$parser" >> "$entry"
    cp "$entry" "$out/$name.miz"
    observe "$name" imported source.parsing indexed
    reject "$name" kernel.definition.existence
  fi
  grep -Fq "func $name:" "$out/cut"
  sed -i "$((start+2))s/ means$/ equals fol_zero;/;$((start+3)),$((end-1))s/.*//" "$out/cut"
done

# Original and evidence-bearing packages are distinct. Flat and nested
# are diagnostic consumers. Restore the unchanged consumer before binding.
sites() {
  local gen=$1 lane=$2 at terms="src/$P/terms.miz"
  cp -r "$out/$gen" "$out/$gen-$lane"
  cd "$out/$gen-$lane"
  if [[ $lane = cited ]]; then
    cp "$out/prefix/src/source/addition.miz" src/source/
    cp "$out/parsing.miz" "$entry"
  fi
  case $gen in
    106) set -- 26909 27324 27706 28795 ;;
    107) set -- 31430 ;;
    108)
      sed '529s/pc_tag(pc_get(I.nodes, t))/tag/;530s/PilotMatchedBinding/PilotSelectionBinding/' \
        "$out/$gen/$terms" > "$terms"
      observe "108-$lane-flat" application "$mod.terms" 32207
      sed '530s/PilotMatchedBinding/PilotSelectionBinding/' "$out/$gen/$terms" > "$terms"
      observe "108-$lane-nested" application "$mod.terms" 32207
      cp "$out/$gen/$terms" "$terms"
      set -- 32207 ;;
  esac
  cmp "$out/$gen/$terms" "$terms"
  for at; do observe "$gen-$lane-$at" application "$mod.terms" "$at"; done
  if [[ $lane = original ]]; then sha256sum -c --quiet "$out/$gen.files"; fi
}
for gen in 106 107 108; do
  sites "$gen" original
  sites "$gen" cited
done
for id in 106-original-{26909,27324,27706,28795} 107-original-31430 108-original-{nested,32207}; do
  grep -q '^candidate ' "$out/$id.out"
  reject "$id" kernel.definition.existence
done
reject 108-original-flat kernel.theorem.unproved

# Keep the live-state negatives and a positive fixed-tag control from
# classification.sh. No scratch binding contributes to the original count.
cp -r "$out/108" "$out/controls"
cd "$out/controls"
terms="src/$P/terms.miz"
control() {
  sed "$3" "$out/108/$terms" > "$terms"
  if cmp -s "$out/108/$terms" "$terms"; then exit 1; fi
  cp "$terms" "$out/$1.miz"
  observe "$1" application "$mod.terms" "$2"
  if [[ $1 = fixed ]]; then
    [[ $(cat "$out/$1.status") = 0 ]]
  else
    grep -q '^candidate ' "$out/$1.out"
    reject "$1" kernel.theorem.unproved
  fi
}
flat='529s/pc_tag(pc_get(I.nodes, t))/tag/;530s/PilotMatchedBinding/PilotSelectionBinding/'
fixed="512,513s/pc_tag(pc_get(I.nodes, t))/src_object                /;$flat"
control fixed 32207 "$fixed"
control no-selection 32207 "$fixed;516s/assert/::    /"
control no-write 32207 "$fixed;521s/assert/::    /"
control reassigned 32207 "$fixed;517s/:: Instantiate the row theorem/p := s; :: Instantiate the row/"
control swapped 31249 's/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'
control false-prior 31476 '519s/<>/= /'
control reset 31609 's/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'

# These are first stops at the comparison revision, not requirements
# for a future processor that implements general means evidence.
[[ $(wc -l < "$out/commands") = 54 ]]
reject cited-local subset.source.unsupported_or_inconsistent
for id in cited-call cited-linked 106-cited-{26909,27324,27706,28795} 107-cited-31430 108-cited-{flat,nested,32207}; do
  reject "$id" 'load: declaration.unsupported-notation'
done
(cd "$out" && sha256sum *.miz positive lemmas cited *.files *.out *.err *.status > SHA256SUMS)
wc -l "$out/commands"
