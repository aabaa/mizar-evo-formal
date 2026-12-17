# Sourced by imports.sh. Base is used only by the inversion comparison.
format=indexed
B=20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab
echo "$B" > "$W/base.rev"
mkdir "$W/base"
git -C "${BASE:?set BASE to the Base repository}" archive "$B" | tar -xC "$W/base"
cp -r "$W/unit" "$W/proof"
D="$W/proof/src"
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$D/")
(cd "$root" && cp --parents "$P"/{leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,append,coverage,bytes,projections,reach}.miz "$D/")
cp -r "$W/proof" "$W/strict"
(cd "$root/formal" && cp --parents source/parsing.miz "$W/strict/src/")
(cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check}.miz "$W/strict/src/")
cp -r "$W/proof" "$W/compare"
printf '\n[dependencies]\nbase = { path = "../base/foundation" }\n' >> "$W/compare/Cargo.toml"
(cd "$root" && cp --parents "$P/inversion.miz" "$W/compare/src/")
(cd "$W/compare" && cargo generate-lockfile --offline)

control() {
  local id=$1 edit=$2
  sed "$edit" "$W/$name.miz" > "$W/$id.miz"
  if cmp -s "$W/$name.miz" "$W/$id.miz"; then echo "unchanged $id" >&2; exit 1; fi
  cp "$W/$id.miz" "$file"
  probe "$id" imported "$mod.$name" kernel.theorem.unproved "loaded $mod.$name" "collected $count"
  cp "$W/$name.miz" "$file"
}

mod=tests.parsing.subsettrans
while read -r name count linked direct; do
  cd "$W/proof"
  if [[ $name = inversion ]]; then cd "$W/compare"; fi
  file="src/$P/$name.miz"
  fol=src/fol/syntax.miz
  libs=("$fol" src/foundation/{integers,collections,data}.miz src/source/syntax.miz)
  tables=("src/$P"/{rows,tables,occurrences}.miz)
  reads=("src/$P"/{leaves,spellings,readings}.miz)
  case $name in
    projections|bytes) files=("${libs[@]}" "$file") ;;
    coverage) files=("${libs[@]}" "${reads[@]}" "$file") ;;
    scan) files=("$fol" "$file") ;;
    append) files=("${libs[@]}" "${tables[@]}" "$file") ;;
    positions) files=("${libs[@]}" "${reads[@]}" "src/$P"/{scan,walk}.miz "$file") ;;
    reach) files=("${libs[@]}" "${reads[@]}" "src/$P/coverage.miz" "${tables[@]}" "src/$P/append.miz" "$file") ;;
    inversion) files=(../base/foundation/src/relations.miz "${libs[@]}" "src/$P/projections.miz" "${tables[@]}" "src/$P/append.miz" "$file") ;;
    *) exit 2 ;;
  esac
  cp "$file" "$W/$name.miz"
  sed '/^import /d' "${files[@]}" > src/sample.miz
  cp src/sample.miz "$W/local-$name.miz"
  probe "$name" imported "$mod.$name" success "$linked"
  probe "local-$name" direct sample success "$direct"
  case $name in
    projections)
      control wrong-side '/^theorem PilotProject:/,/^proof$/s/a = x \& b = y/a = y \& b = x/'
      control lost-word '/^theorem PilotTokenProjection:/,/^proof$/s/word = B/word = k/'
      control children-tag '/^theorem PilotNodeProjection:/,/^proof$/s/tag = k/tag = C/'
      control lost-coordinate '/^theorem PilotProject:/,/^  Paired:/s/ \& (pilot_coordinates z, x, y)//' ;;
    inversion)
      control swap-parts '/^theorem PilotCoordinates:/,/^proof$/s/pilot_coordinates p, x, y/pilot_coordinates p, y, x/'
      control no-range '/^theorem PilotExactDomain:/,$s/, GraphRangeDef;/;/' ;;
    coverage)
      control allow-maximum '/^theorem PilotNoMissing:/,/^  Empty:/s/(pilot_no_top M) \& //'
      control no-parent '/^theorem PilotTreeBounds:/,/^  Shape:/s/(pilot_parents N, n, last) \& //'
      control no-root '/^theorem PilotTreeBounds:/,/^  Shape:/s/last in K \& //'
      control open-edge '/^theorem PilotTreeBounds:/,/^  Shape:/s/ \& (pilot_closed N, n, last, K)//' ;;
    bytes)
      control any-byte '/^theorem PilotByteInjective:/,/^  Left:/s/src_seq1(x) = src_seq1(y)/src_seq1(x) = src_seq1(x)/'
      control same-third '/^theorem PilotNameSeparation:/,/^  First:/s/ \& y in z \&/ \& y = z \&/'
      control no-order '/^theorem PilotOrderedBytes:/,/^  Earlier:/s/ \& x in y//';;
    reach)
      control reverse-child '/^theorem PilotChildOrder:/,/^proof$/s/u in p/p in u/'
      control failed-token '/^theorem PilotOperandIndices:/,/^  Match:/s/or q = fol_zero/or p <> fol_zero/'
      control key-value '/^theorem PilotValueIndex:/,/^proof$/s/j = i/j = x/'
      control stale-row '/^theorem PilotExtensionCases:/,/^proof$/s/j = n \& y = x/j = n \& y = n/' ;;
    scan)
      control after-end '/^theorem PilotBoundStep:/,/^  Prior:/s/i in n/i = n/'
      control no-group-exit '/^theorem PilotGroupBounds:/,/^proof$/s/b in n or b = n/b in n/'
      control missing-six '/^  pred PilotCutHalfDef:/,/^end;/s/j = six/j = four/' ;;
    positions)
      control collapsed-slot '/^theorem PilotHalfUnique:/,/^  by /s/ \& four <> fol_two//'
      control different-name '/^theorem PilotPositionUnique:/,/^  Same:/s/pilot_position B, f, g, h, i, j, a, b/pilot_position g, f, g, h, i, j, a, b/' ;;
    append)
      control wrong-join '/^theorem PilotJoinInputs:/,/^proof$/s/lib_concat R, i, src_seq1(x), j/lib_concat R, j, src_seq1(x), i/'
      control wrong-offset '/^theorem PilotJoinInputs:/,/^proof$/s/lib_nat_add i, fol_zero, i/lib_nat_add i, fol_one, i/' ;;
  esac
done <<'CASES'
projections 200 156c4b70b0687271156ec61461fd2c8e6f4500594fa18d3a941736e2ca75b909 b5e92494ced3720606850a483e7b766a3318e90382f004e383b2c48f186a449c
bytes 193 0d479766aaf924d47507bc807543316eeaef5a9e408a95f2174287848ed8b447 b8fac4d2750723609515e5a829cd565e3c07d31372cccd2ce95e8fea81be182a
coverage 233 dc80de19a9b36cc53297363ca878913b765e849e6d7080f00bb5207719f5a472 ed9f1dc2e1efbeca650b564e73514e917cb09ae9d0d3a4b151b9f51c67570ab9
scan 90 58fe44188427b0a43f3dd74e3460b87e6f515555ad880575e84311d9d73e9822 982a712adb0630ddb075c0fb6ba618f5764af445478afb63cb807d96bb214172
append 260 44480b35f41b6d60ffefacdaf3d2b1d6e02caf0d26ec4e4de9cf9280b225bbf8 7bac82b8cc034da7f3be8999a8a40ecff6509b03e48c3ccb14cecc82579636af
positions 261 40ebbe9e939a0f11ba4b071cb29bd41aad8244a98d5b65199b1d1000c57371a1 3d0fa38e6cbae646113ff77f8fceefc895afefe984a89fa25751c955faf384e9
reach 311 090551a6c26f03ead7281b3cf65a6e4ec123f7d5aae371e644e7d423627f6623 7fad4fde021f92c367a8d13c091b2e33f7ce44761f56a63db9f425d90ab44f10
inversion 277 683dc965e426d94aae8e9ed5a0c26987ade895eefe8a152fd0b381bd36799a79 c074378e5dd29bb5d055c9b3559c16b27389fc42bf065ddf74facef9ef272166
CASES

# Compare direct unfolding with the same claim via a named order test.
cp -r "$W/unit" "$W/micro"
cd "$W/micro"
cat > src/sample.miz <<'MIZ'
definition
  let x, b be set;
  pred BelowDef: below(x, b) means x = b or x in b;
end;
definition
  let M, b be set;
  pred TopDef: top(M, b) means for x being set st x in M holds (below x, b);
end;
definition
  let M be set;
  pred RawDef: raw(M) means
    ex b being set st b in M & (for x being set st x in M holds x = b or x in b);
end;
theorem Greatest:
  for M being set st (raw M) holds ex b being set st b in M & (top M, b)
  by RawDef, BelowDef, TopDef;
MIZ
cp src/sample.miz "$W/one-step.miz"
probe one-step imported sample kernel.theorem.unproved "loaded sample" "collected 4"
sed -i '/^  by RawDef/,$d' src/sample.miz
cat >> src/sample.miz <<'MIZ'
proof
  let M be set;
  assume Input: (raw M);
  Step: (ex b being set st b in M & (for x being set st x in M holds (below x, b)))
  proof
    thus thesis by Input, RawDef, BelowDef;
  end;
  Copy: (ex S being set st S = M & (ex b being set st b in S & (top S, b)))
  proof
    take M;
    thus thesis by Step, TopDef;
  end;
  thus thesis by Copy;
end;
MIZ
cp src/sample.miz "$W/staged.miz"
probe staged imported sample success ed968cc00273109ed0c6dc5abe327f61545d5f3c500917aad96b80a571e0b0f7

# Keep the same Structure. Vary the predicate parameter and the projection site.
cat > src/selector.miz <<'MIZ'
definition
  struct Entry where
    field value -> set;
  end;
end;
definition
  let I be Entry;
  let x be set;
  pred StoredDef: stored(I, x) means I.value = x;
end;
theorem Read: for I being Entry holds for x being set st (stored I, x) holds I.value = x by StoredDef;
MIZ
cp src/selector.miz "$W/selector.miz"
probe selector imported selector kernel.theorem.unproved "loaded selector" "collected 3"
sed 's/let I be Entry;/let I be set;/;s/I.value/I/g;s/I being Entry/I being set/' src/selector.miz > src/plain.miz
cp src/plain.miz "$W/plain.miz"
probe plain imported plain success e84c4cbe9e7b7ca4a7e656c82a5c5d203f6d304fe7402ad79bdc50313ceb10b4
sed 's/let I be Entry;/let I be set;/;s/means I.value/means I/;s/(stored I, x)/(stored I.value, x)/' src/selector.miz > src/projected.miz
cp src/projected.miz "$W/projected.miz"
probe projected imported projected success 2c31b5f7f1d0594b8e3ca98db43ccf66a4bf3295dfc4b88c097c1c3199a2d577

source "$root/$P/comparison/selected.sh"
cd "$W/strict"
while read -r entry imports refs; do
  probe "strict-$entry" selected "$mod.$entry" algorithms.unsupported_source_types \
    "loaded $mod.$entry $imports" "references $refs"
done <<'ENTRIES'
whole 12 504
terms 26 1034
reference 27 377
check 28 118
ENTRIES
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/strict-target"
for action in check build; do
  id=strict-cargo-$action
  rc=0
  cargo mizar "$action" --offline --locked > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  [[ $rc = 1 && ! -s $W/$id.out ]]
  echo 'cargo mizar: formal: fol.syntax: algorithms.unsupported_source_types' | cmp - "$W/$id.err"
done

for kind in PilotNoMissing PilotCutHalf PilotNodeProjection PilotExtensionCases; do
  sed "s/$kind/NoSuchStep/g" "src/$P/terms.miz" > "src/$P/wrong.miz"
  probe "missing-$kind" refs "$mod.wrong" 'references: name.unresolved: NoSuchStep'
  mv "src/$P/wrong.miz" "$W/missing-$kind.miz"
done
