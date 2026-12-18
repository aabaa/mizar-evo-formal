#!/usr/bin/env bash
# #60. Pass the #109 replay lane ($1) after run-case, then 106 or 108.
# O §§10.3.2, 20.4.2. Change only scratch inputs. No substituted result
# establishes a real operation, an original proof or a pilot credit.
set -euo pipefail
export LC_ALL=C
W=$(realpath "$1")
D=$(cd "$(dirname "$0")" && pwd)
P=src/tests/parsing/subsettrans
terms=$P/terms.miz
parser=src/source/parsing.miz
case $2 in
  106) base=$W/106/matched; sites=(26909 27324 27706 28795) ;;
  108) base=$W/108/fields; sites=(nested original) ;;
  *) exit 2 ;;
esac
out=$(mktemp -d)
echo "$out"
cp -r "$base" "$out/input"
cd "$out/input"
sha256sum -c --quiet "$base.files"

observe() {
  local id=$1 bin=$2 rc=0
  shift 2
  "$W/target/debug/$bin" "$@" > "$out/$id.out" 2> "$out/$id.err" || rc=$?
  echo "$rc" > "$out/$id.status"
  echo "$id ($rc)"
  cat "$out/$id.out" "$out/$id.err"
  if ((rc)); then
    [[ $rc = 1 && -s $out/$id.err ]]
  else
    [[ ! -s $out/$id.err ]]
    if [[ $bin = application ]]; then grep -Fxq 'release accepted' "$out/$id.out"; fi
  fi
}
select_site() {
  local at=$2
  cp "$base/$terms" "$terms"
  if [[ $2 = nested ]]; then
    sed -i '530s/PilotMatchedBinding/PilotSelectionBinding/' "$terms"
  fi
  if [[ $2 = nested || $2 = original ]]; then at=32207; fi
  sha256sum "$terms" >> "$out/inputs"
  observe "$1-$2" application tests.parsing.subsettrans.terms "$at"
  grep -q '^references Ok(' "$out/$1-$2.out"
  grep -q '^candidate ' "$out/$1-$2.out"
}

# In source order replace earlier implicit bodies with constant zero.
# Compare the prefix before and through the next *actual* definition.
# Mark just that definition with an unconstrained result in the full
# package. An earlier existence stop would hide this uniqueness error.
stage() {
  awk -v done="$1" -v mark="$2" '
    /^  func .* means$/ { n++; skip=(n<=done || n==mark); print; next }
    /^end;$/ { skip=0 }
    skip { if (!seen[n]++) print n==mark ? "    it = it;" : "    it = fol_zero;"; else print ""; next }
    { print }
    END { if (n!=7) exit 1 }
  ' "$base/$parser" > "$parser"
}
names=(Add Left Right Get Length GetLastIndex Concat)
positions=(190 210 211 212 214 215 216)
for i in "${!names[@]}"; do
  name=${names[i]}
  # Keep the current body and the entire suffix at each selected site.
  # At i=0 these are the original packages (only nested changes a citation).
  stage "$i" 0
  if ((i == 0)); then cmp "$base/$parser" "$parser"; fi
  sha256sum "$parser" >> "$out/inputs"
  for site in "${sites[@]}"; do select_site "body-$name" "$site"; done
  if [[ $2 = 106 ]]; then
    line=$(grep -n "^  func Pc${name}Def:" "$parser" | cut -d: -f1)
    cp "$parser" "$out/full"
    if ((i)); then
      head -n "$((line-3))" "$out/full" > "$parser"
      observe "before-$name" imported source.parsing indexed
    else
      observe before-Add imported source.syntax indexed
    fi
    sed "/^  func Pc${name}Def:/,/^end;$/ { /^end;$/q; }" "$out/full" > "$parser"
    observe "through-$name" imported source.parsing indexed
    grep -Fxq "collected ${positions[i]}" "$out/before-$name.out"
    grep -Fxq "collected $((positions[i]+1))" "$out/through-$name.out"
    grep -Fxq 0 "$out/before-$name.status"

    # Remove pc_add and unrelated parsing declarations altogether.
    # Length uses only PcSequenceDef here. The last two still need
    # pc_length, so keep its diagnostic zero body from this stage.
    if ((i)); then
      {
        head -n 5 "$out/full"
        case $name in
          Length) sed -n '177,180p' "$out/full" ;;
          GetLastIndex|Concat) sed -n '177,185p' "$out/full" ;;
        esac
      } > "$parser"
      if [[ $name = Length || $name = GetLastIndex ]]; then
        observe "reduced-before-$name" imported source.parsing indexed
      fi
      sed -n "$((line-2)),/^end;$/p" "$base/$parser" >> "$parser"
      sha256sum "$parser" >> "$out/inputs"
      observe "reduced-$name" imported source.parsing indexed
    fi
  fi
  stage "$i" "$((i+1))"
  sha256sum "$parser" >> "$out/inputs"
  for site in "${sites[@]}"; do select_site "$name" "$site"; done
done
stage 7 0
sha256sum "$parser" >> "$out/inputs"
for site in "${sites[@]}"; do select_site constants "$site"; done

# The two pilot_set consumers also collect these implicit definitions.
# The import probe needs a declaration-only head. The selected probes
# below always use the whole file, including its Algorithm.
if [[ $2 = 106 ]]; then
  group=$P/group.miz
  head -n 18 "$base/$P/head.miz" > "$P/head.miz"
  head -n 62 "$base/$group" > "$group"
  observe before-Words imported tests.parsing.subsettrans.group indexed
  head -n 73 "$base/$group" > "$group"
  observe through-Words imported tests.parsing.subsettrans.group indexed
  sed '66,72c\    it = fol_zero;
       75q' "$base/$group" > "$group"
  observe before-Width imported tests.parsing.subsettrans.group indexed
  sed -n '76,83p' "$base/$group" >> "$group"
  observe through-Width imported tests.parsing.subsettrans.group indexed
  cp "$base/$P/head.miz" "$P/head.miz"
  for test in words-marked words-zero width-marked width-zero; do
    value=it
    if [[ $test = *-zero ]]; then value=fol_zero; fi
    if [[ $test = words-* ]]; then
      sed "66,72c\\    it = $value;" "$base/$group" > "$group"
    else
      sed "66,72c\\    it = fol_zero;
           79,82c\\    it = $value;" "$base/$group" > "$group"
    fi
    for site in 26909 27324; do select_site "$test" "$site"; done
  done
  cp "$base/$group" "$group"
fi
cp "$base/$parser" "$parser"
cp "$base/$terms" "$terms"

# The same 11-item old signature as stops.sh. Separate the two obligations
# of PlanNaturalAddition, then include the fallback of PcAddDef.
if [[ $2 = 106 ]]; then
  {
    sed -n '8,10p;24,27p;172,235p' src/fol/syntax.miz
    sed -n '6,15p' src/foundation/integers.miz
  } > src/basis.miz
  for test in total unique outcome-total outcome-unique transfer wrong-key fallback witness uniqueness; do
    {
      echo 'import formal.basis;'
      if [[ $test != total && $test != unique ]]; then
        sed -n '3,19p' "$D/addition.miz"
      fi
      case $test in
        total) echo 'theorem Total: for a, b being set st fol_natural(a) & fol_natural(b)
          holds ex c being set st lib_nat_add(a, b, c) by LibNatAddDef;' ;;
        unique) echo 'theorem Unique: for a, b, c, d being set st fol_natural(a) & fol_natural(b) &
          lib_nat_add(a, b, c) & lib_nat_add(a, b, d) holds c = d by LibNatAddDef;' ;;
        outcome-total) echo 'theorem SumTotal: for a, b being set holds ex c being set st (outcome a, b, c)
          by OutcomeDef, LibNatAddDef;' ;;
        outcome-unique) echo 'theorem SumUnique: for a, b, c, d being set st (outcome a, b, c) & (outcome a, b, d)
          holds c = d by OutcomeDef, LibNatAddDef;' ;;
        *) cat "$D/endpoint.miz" ;;
      esac
    } > src/checksum.miz
    case $test in
      wrong-key) sed -i 's/D, b, d)/D, fol_zero, d)/g' src/checksum.miz ;;
      fallback) sed -i 's/\& c = fol_zero/\& c <> fol_zero/' src/checksum.miz ;;
      witness) sed -i '/^theorem LiftWitness:/,/^end;/s/ \& (lib_nat_add a, b, c)//' src/checksum.miz ;;
      uniqueness) sed -i 's/((lib_nat_add a, b, c) \& (lib_nat_add a, b, d) implies c = d)/a = a/' src/checksum.miz ;;
    esac
    sha256sum src/checksum.miz >> "$out/inputs"
    observe "sum-$test" imported checksum indexed
    if [[ $test = transfer ]]; then
      cat src/basis.miz <(tail -n +2 src/checksum.miz) > src/sample.miz
      observe sum-local direct
    fi
  done
fi

# Compare complete quantified laws with instances at the live bindings.
# With all variables bound, even p, these are only restatements.
if [[ $2 = 108 ]]; then
  for test in group detached lookup inner outer no-tag no-selection no-write mixed match live-p live-o partial current read actual; do
    case $test in
      group|detached) range=207,213; cite=PilotGroupChild ;;
      match|live-p|live-o|partial) range=109,113; cite=PilotMatchedBinding ;;
      *) range=281,287; cite=PilotTypeLookup ;;
    esac
    sed -n "${range}p" "$P/binding.miz" |
      sed "1s/^  for/assert for/;\$s/\$/ by $cite;/" > "$out/goal"
    case $test in
      detached) sed -i 's/pilot_type_data N, w,/pilot_type_data N, g,/' "$out/goal" ;;
      inner) sed -i 's/site = fol_one implies k = src_object/site = fol_one implies k = src_notation/' "$out/goal" ;;
      outer) sed -i 's/site <> fol_one implies k = src_notation/site <> fol_one implies k = src_object/' "$out/goal" ;;
      no-tag) sed -i 's/tag = k/tag = tag/' "$out/goal" ;;
      no-selection) sed -i 's/p in pilot_selection(tag, o, s)/p = p/' "$out/goal" ;;
      no-write) sed -i 's/r in pilot_writes(g, a, t, p, r)/r = r/' "$out/goal" ;;
      mixed) sed -i 's/t, p, r)/t, s, r)/' "$out/goal" ;;
      live-p) sed -i '1s/, p, r/, r/' "$out/goal" ;;
      live-o) sed -i '1s/tag, o, s/tag, s/' "$out/goal" ;;
      partial|current|read|actual)
        vars='b, v, site, S, z, k'
        if [[ $test != partial ]]; then vars='b, v, site, S, z, x, y, k'; fi
        sed -i "1cassert for $vars being set st" "$out/goal"
        sed -i 's/\<N\>/I.nodes/g;s/\<n\>/count/g;s/\<r\>/row/g' "$out/goal"
        if [[ $test = read ]]; then
          sed -i '1s/, z, x/, x/;2,$s/\<z\>/pc_get(I.nodes, t)/g' "$out/goal"
        elif [[ $test = actual ]]; then
          sed -i '1s/, S, z, x, y, k//;2,$ {
            s/\<k\>/pc_tag(z)/g;s/\<y\>/pc_right(x)/g;s/\<x\>/pc_right(z)/g
            s/\<z\>/pc_get(I.nodes, t)/g;s/\<S\>/pilot_set/g
          }' "$out/goal"
        fi ;;
    esac
    {
      head -c 32207 "$base/$terms"
      cat "$out/goal"
      sed -n '531,$p' "$base/$terms"
    } > "$terms"
    sha256sum "$terms" >> "$out/inputs"
    observe "guard-$test" application tests.parsing.subsettrans.terms 32207
    if [[ $test = read || $test = actual ]]; then
      stage 0 1
      observe "guard-$test-marked" application tests.parsing.subsettrans.terms 32207
      cp "$base/$parser" "$parser"
    fi
  done
  cp "$base/$terms" "$terms"
fi
sha256sum -c --quiet "$base.files"
