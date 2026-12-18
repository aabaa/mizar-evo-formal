#!/usr/bin/env bash
# #60. Pass a fresh #106 replay directory with matched/ and target/debug/.
# These are observations on smaller inputs, never verdicts on pilot_terms.
set -euo pipefail
export LC_ALL=C
W=$(realpath "$1")
P=tests/parsing/subsettrans
mod=tests.parsing.subsettrans
out=$(mktemp -d)
echo "$out"
cp -r "$W/matched" "$out/input"
cd "$out/input"
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$out/files"
(cd "$out" && echo '7d880c5f1b53591eb7f781f4817b2408ed1b596ec158b1f543dbe1d07a0aea7d  files' | sha256sum -c -)

terms=src/$P/terms.miz
sample=src/$P/point.miz
observe() {
  local id=$1 bin=$2 rc=0
  shift 2
  "$W/target/debug/$bin" "$@" > "$out/$id.out" 2> "$out/$id.err" || rc=$?
  echo "$rc" > "$out/$id.status"
  echo "$id ($rc)"
  cat "$out/$id.out" "$out/$id.err"
  if ((rc == 0)); then
    [[ ! -s $out/$id.err ]]
    if [[ $bin == application ]]; then grep -Fxq 'release accepted' "$out/$id.out"; fi
  else
    [[ $rc == 1 && -s $out/$id.err ]]
  fi
  if [[ $bin == application ]]; then
    grep -q '^references Ok(' "$out/$id.out"
    grep -Eq '^(collection |candidate )' "$out/$id.out"
  fi
}
point() {
  local site
  site=$(grep -bo 'assert ' "$sample" | cut -d: -f1)
  [[ $site =~ ^[0-9]+$ ]]
  cp "$sample" "$out/$1.miz"
  observe "$1" application "$mod.point" "$site"
}

# One original checkpoint at a time. Remove surrounding loops and facts.
# Then replace dependent terms with inputs, or use a known constructor
# for the immutable alias. None of these substitutions establishes a read.
for cut in child projection alias binding; do
  case $cut in
    child) lines=458,459 ;;
    projection) lines=463,464 ;;
    alias) lines=467,468 ;;
    binding) lines=484,485 ;;
  esac
  {
    echo 'import formal.source.syntax, formal.source.parsing, .group, .leaves, .binding, .rows;'
    echo 'definition let I be SrcInput; let t, g, a, o, s, row, S, k, z be set;'
    echo '  algorithm point(I, t, g, a, o, s, row, S, k, z) -> set do'
    sed -n "${lines}p" "$terms"
    echo '  return t; end; end;'
  } > "$sample"
  point "only-$cut"
  sed -i 's/pilot_set/S/g;s/pc_tag(pc_get(I.nodes, t))/k/g;s/pc_get(I.nodes, t)/z/g' "$sample"
  if [[ $cut = alias ]]; then
    sed -i '1iimport formal.fol.syntax as FolSyntax;' "$sample"
    sed -i 's/:= k;/:= fol_pair(t, t);/;s/ = k;/ = fol_pair(t, t);/' "$sample"
  fi
  point "free-$cut"
done

# O §10.3.2. Keep exactly the eleven declarations used by PcAddDef.
{
  sed -n '8,10p;24,27p;172,235p' src/fol/syntax.miz
  sed -n '6,15p' src/foundation/integers.miz
} > src/basis.miz
cp src/basis.miz src/first.miz
sed -n '7,12p' src/source/parsing.miz >> src/first.miz
observe basis imported basis indexed
observe first imported first indexed
grep -Fxq 'collected 11' "$out/basis.out"
grep -Fxq '0' "$out/basis.status"
grep -Fxq 'collected 12' "$out/first.out"
grep -Fxq 'Error: "kernel.definition.existence"' "$out/first.err"
cat > "$sample" <<'MIZ'
import formal.first;
definition let t be set;
  algorithm point(t) -> set do
    const tag := pc_add(t, t);
    assert tag = pc_add(t, t);
    return t;
  end;
end;
MIZ
point small-call

# O §§16.5, 20.4.2. Separate the number of references from their owner.
for id in two one local; do
  case $id in
    two) ref='PilotGroupMatchDef, PilotPrefixMatchDef' ;;
    one) ref=PilotGroupMatchDef ;;
    local) ref=PilotProviderGroupsDef ;;
  esac
  sed "448,449c\\                by $ref;" "$W/matched/$terms" > "$terms"
  observe "group-$id" application "$mod.terms" 25951
done
cp "$W/matched/$terms" "$terms"

# A single imported predicate and its immediate theorem suffice separately.
cat > "src/$P/laws.miz" <<'MIZ'
definition let x be set; pred SameDef: same(x) means x = x; end;
theorem AllSame: for x being set holds (same x) by SameDef;
MIZ
for ref in SameDef AllSame 'SameDef, AllSame'; do
  cat > "$sample" <<MIZ
import .laws;
definition let t be set;
  algorithm point(t) -> set do
    assert for x being set holds (same x) by $ref;
    return t;
  end;
end;
MIZ
  point "cite-${ref//, /-}"
done
sha256sum -c --quiet "$out/files"
