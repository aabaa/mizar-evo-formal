#!/usr/bin/env bash
# #60. From a fresh #109 replay lane. O §§16.5, 20.4.2. Two Mizar modules only.
# Compare citation count separately from specializing one variable at t.
set -euo pipefail
export LC_ALL=C
W=$(realpath "$1")
out=$(mktemp -d)
echo "$out"
cp -r "$W/unit" "$out/input"
cd "$out/input"
cat > src/laws.miz <<'MIZ'
definition let x, y be set; pred SameDef: same(x, y) means x = y; end;
theorem AllSame: for x, y being set st x = y holds (same x, y) by SameDef;
MIZ
for variant in full live false broken; do
  case $variant in
    full) goal='for x, y being set st x = y holds (same x, y)' ;;
    live) goal='for x being set st x = t holds (same x, t)' ;;
    false) goal='for x being set holds (same x, t)' ;;
    broken) sed -i 's/st x = y/st x <> y/' src/laws.miz
            goal='for x, y being set st x = y holds (same x, y)' ;;
  esac
  for ref in SameDef AllSame 'SameDef, AllSame' 'AllSame, SameDef'; do
    id="$variant-${ref//, /-}"
    cat > src/point.miz <<MIZ
import formal.laws;
definition let t be set;
  algorithm point(t) -> set do
    assert $goal by $ref;
    return t;
  end;
end;
MIZ
    at=$(grep -bo 'assert ' src/point.miz | cut -d: -f1)
    sha256sum src/{point,laws}.miz >> "$out/inputs"
    rc=0
    "$W/target/debug/application" point "$at" > "$out/$id.out" 2>"$out/$id.err" || rc=$?
    echo "$rc" > "$out/$id.status"
    echo "$id ($rc)"
    grep -q "^references Ok(" "$out/$id.out"
    if ((rc)); then
      [[ $rc = 1 && -s $out/$id.err ]]
    else
      [[ ! -s $out/$id.err ]]
      grep -Fxq "release accepted" "$out/$id.out"
    fi
    cat "$out/$id.out" "$out/$id.err"
  done
done
