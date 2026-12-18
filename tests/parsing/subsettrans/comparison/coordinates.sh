# #60. Sourced from imports.sh by proof-checks.sh --pilot-coordinates.
# Use the same proof fragment in a small local signature and after the
# original 190 imported items. No preceding parsing functors are needed.
format=indexed
parser=$root/formal/source/parsing.miz
proofs=$root/$P/comparison/coordinates.miz
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz \
  source/syntax.miz "$D/")
sed -n '8,14p;24,27p' "$D/fol/syntax.miz" > "$W/local.head"
head -6 "$parser" > "$W/linked.head"
{
  sed -n '5,30p' "$root/$P/projections.miz"
  sed -n '11,21p;/^theorem PilotPairFields:/,/^end;$/p' "$root/$P/singleton.miz"
  cat "$proofs"
} > "$W/fragment"
if grep -Eq '^open |^import |pc_(left|right)\(|Pc(Left|Right)Def:' "$W/fragment"; then exit 1; fi

# O §16.6.1. Compare all three copies of each body with the original,
# including the pair guard and the non-pair branch.
for side in Left Right; do
  sed -n "/^  func Pc${side}Def:/,/^end;$/p" "$parser" | sed '1d;$d;s/;$//' > "$W/$side.body"
  x=$(sed 's/\bit\b/x/g' "$W/$side.body" | tr -d '[:space:]')
  y=$(sed 's/\bit\b/y/g' "$W/$side.body" | tr -d '[:space:]')
  goal=$(sed -n "/^theorem Pc${side}Obligations:/,/^proof$/p" "$proofs" | sed '1d;$d' | tr -d '[:space:]')
  [[ $goal = "forzbeingsetholds(exxbeingsetst$x)&(forx,ybeingsetst($x)&($y)holdsx=y)" ]]
done

inputs() {
  cat "$W/local.head" "$1" > src/sample.miz
  cat "$W/linked.head" "$1" > src/source/parsing.miz
}
inputs "$W/fragment"
probe local direct sample success 58a076202175ccf16df8d74d2b85504eddda07e18183f3944113c72382c6763f
probe linked imported source.parsing success f84bd9afa48cd0069e36a9c9c5d8f7f892d8d669b604561009a4570cee22bfb3

# Each mutation retains both goals and must reach the theorem check.
negative() {
  sed "$2" "$W/fragment" > "$W/$1.miz"
  if cmp -s "$W/fragment" "$W/$1.miz"; then exit 1; fi
  inputs "$W/$1.miz"
  probe "$1-local" direct sample kernel.theorem.unproved 'collected 19'
  probe "$1-linked" imported source.parsing kernel.theorem.unproved 'loaded source.parsing' 'collected 206'
}
negative left-swap  '/^theorem PcTotal:/,/^end;$/s/take u;/take v;/'
negative right-swap '/^theorem PcTotal:/,/^end;$/s/take v;/take u;/'
negative left-default  '/^    Left: (ex x being set st pilot_left/,/^    end;$/s/take fol_zero;/take fol_one;/'
negative right-default '/^    Right: (ex y being set st pilot_right/,/^    end;$/s/take fol_zero;/take fol_one;/'
negative left-repeat  '/^        Y: (y = u)/,/^        end;$/s/Pair, Two/Pair, One/'
negative right-repeat '/^        Y: (y = v)/,/^        end;$/s/Pair, Two/Pair, One/'
for side in Left Right; do
  negative "$side-no-total" "/^theorem Pc${side}Obligations:/,/^end;$/s/by Total, PcTotalDef, Law/by Law/"
  negative "$side-no-law" "/^theorem Pc${side}Obligations:/,/^end;$/s/PcTotalDef, Law,/PcTotalDef,/"
done

# Append just one genuine declaration at a time. Separately try citing
# both conjuncts of its theorem in the two correctness clauses (O §10.6).
for side in Left Right; do
  inputs "$W/fragment"
  start=$(sed -n "/^  func Pc${side}Def:/=" "$parser")
  sed -n "$((start-2)),/^end;$/p" "$parser" > "$W/$side.miz"
  for entry in src/sample.miz src/source/parsing.miz; do
    cat "$W/$side.miz" >> "$entry"
  done
  probe "$side-local" direct sample kernel.definition.existence 'collected 20'
  probe "$side-linked" imported source.parsing kernel.definition.existence 'loaded source.parsing' 'collected 207'
  sed -i "\$i\  existence by Pc${side}Obligations;\n  uniqueness by Pc${side}Obligations;" \
    src/sample.miz src/source/parsing.miz
  probe "$side-cited-local" direct sample subset.source.unsupported_or_inconsistent
  probe "$side-cited-linked" imported source.parsing 'load: declaration.unsupported-notation'
done
