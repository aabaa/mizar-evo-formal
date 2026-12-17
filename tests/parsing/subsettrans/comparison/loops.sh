# Sourced by imports.sh. Keep the scratch Base client separate from
# the strict package. The latter imports no Base comparison modules.
format=indexed
B=20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab
echo "$B" > "$W/base.rev"
mkdir "$W/base"
git -C "${BASE:?set BASE to the Base repository}" archive "$B" | tar -xC "$W/base"
# Save the exact template before appending the comparison dependency.
cp Cargo.toml "$W/strict.toml"
printf '\n[dependencies]\nbase = { path = "../base/foundation" }\n' >> Cargo.toml
cargo generate-lockfile --offline
(cd "$root" && cp --parents "$P"/{leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,columns,project,slots,append,complete,zero}.miz "$D/")
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/syntax.miz "$D/")
cp -r "$root/formal" src/
sed '/^open theorem /,$d' "$root/formal/foundation/examples.miz" > src/formal/foundation/examples.miz

rel=../base/foundation/src/relations.miz
fol=src/fol/syntax.miz
libs=("$fol" src/foundation/{integers,collections,data}.miz src/source/syntax.miz)
tables=("src/$P"/{rows,tables,occurrences}.miz)
# Check the exact local and linked transcripts, including proof steps
# for the imported sequence. Do not accept refusal at an earlier stage.
control() {
  local id=$1 edit=$2
  sed "$edit" "$W/$name.miz" > "$W/$id.miz"
  if cmp -s "$W/$name.miz" "$W/$id.miz"; then echo "unchanged $id" >&2; exit 1; fi
  cp "$W/$id.miz" "$file"
  probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" "collected $count"
  cp "$W/$name.miz" "$file"
}

while read -r name count linked direct; do
  file="src/$P/$name.miz"
  mod="tests.parsing.subsettrans.$name"
  case $name in
    examples)
      file=src/formal/foundation/examples.miz
      mod=formal.foundation.examples
      files=(src/formal/fol/syntax.miz src/formal/foundation/{integers,collections,data,examples}.miz) ;;
    leaves) files=("${libs[@]}" "$file") ;;
    readings) files=("${libs[@]}" "src/$P"/{leaves,spellings}.miz "$file") ;;
    scan) files=("$fol" "$file") ;;
    walk) files=("${libs[@]}" "src/$P"/{scan,spellings}.miz "$file") ;;
    positions) files=("${libs[@]}" "src/$P"/{leaves,spellings,readings,scan,walk}.miz "$file") ;;
    append) files=("${libs[@]}" "${tables[@]}" "$file") ;;
    project) files=("$rel" "${libs[@]}" "src/$P"/{leaves,spellings,readings}.miz "$file") ;;
    slots) files=("$rel" "${libs[@]}" "src/$P"/{scan,spellings,walk}.miz "$file") ;;
    complete) files=("$rel" "${libs[@]}" "${tables[@]}" "src/$P"/{spellings,scan,walk,columns}.miz "$file") ;;
    zero) files=("$rel" "${libs[@]}" "$file") ;;
    *) exit 2 ;;
  esac
  cp "$file" "$W/$name.miz"
  sed '/^import /d' "${files[@]}" > src/sample.miz
  cp src/sample.miz "$W/local-$name.miz"
  probe "$name" imported "$mod" success "$linked"
  probe "local-$name" direct sample success "$direct"
  case $name in
    examples)
      control no-injectivity 's/by Valid, Keys, LibEnumeratesDef;/by Valid, Keys;/' ;;
    leaves)
      control failed-token '/^theorem PilotSingleRead:/,/^end;/s/or q = fol_zero/or p <> fol_zero/g'
      control wrong-type '/^theorem PilotGroupTag:/,/^proof$/s/src_type, s, src_object/src_type, s, src_notation/' ;;
    readings)
      control missed-provider '/^theorem PilotProviderReadings:/,/^  Every:/s/u10, h)/u7, h)/'
      control missed-client '/^theorem PilotClientReadings:/,/^  Every:/s/u13, h)/u9, h)/' ;;
    positions)
      control foreign-name '/^theorem PilotReadPosition:/,/^  Cases:/s/\& u in V //'
      control coincident '/^theorem PilotPositionTest:/,$s/(i <> fol_zero or (j <> fol_zero \& j <> fol_two)) \&//' ;;
    scan)
      control no-step 's/by PilotScanStep;/;/'
      control false-hit '/^theorem PilotCursorVisit:/,/^  Step:/s/(B = F iff h = i \& e = j)/(B = F iff h = i)/'
      control odd-hit '/^  pred PilotStrideDef:/,/^end;/s/(h = i implies e <> k) \& //' ;;
    walk)
      control bad-token '/^theorem PilotMatchedBytes:/,/^  Witness:/s/ \& B = F//' ;;
    append)
      control no-fit 's/by PilotAppendFits;/;/'
      control no-offset '/^theorem PilotJoin:/,/^  Laws:/s/ \& (lib_nat_add n, fol_zero, n)//'
      control wrong-tail '/^theorem PilotJoin:/,/^  Laws:/s/src_seq1(x)/src_seq1(n)/'
      control wrong-size '/^theorem PilotJoin:/,/^proof$/s/lib_nat_add n, fol_one, m/lib_nat_add n, fol_zero, m/'
      control wrong-key '/^theorem PilotUnitTrace:/,/^  First:/s/(fol_value D, j, y)/(fol_value D, j, m)/'
      control no-sequence '/^theorem PilotFitsExit:/,/^  Graphs:/s/ \& (fol_sequence T, n)//' ;;
    zero)
      control fixed-value '/^theorem PilotSingleton:/,/^proof$/s/x = n/x = fol_zero/'
      control no-singleton '/^theorem PilotZeroOffset:/,$s/by PilotSingleton;/;/'
      control shifted '/^theorem PilotZeroOffset:/,/^proof$/s/lib_nat_add n, fol_zero, n/lib_nat_add n, fol_one, n/' ;;
    project|slots|complete) ;;
  esac
done <<'CASES'
examples 119 4ddea5922fc93ad467016056e1b2176106601df6285d2e2258f2aa4fdc1a0b28 409b369b6ef44464186605141f7fad86fee5095a6d7da81e7cb2a85bf03c0d7d
leaves 195 26fa7c256fc2a46c87a6918f2e12a80beb20ff16ff2a0508dacf5d661bb5a795 1c1fdf5207caed2de6709d5b2112d611a4fd7db210683cd6a1c116ebb7fa972f
readings 212 a285789634e7293248136caa6489a1248229bfb98a9436a9e0949a33aeb44668 c740d258be5239d956e3e1834a8cafe4988ee58af7866c14dc186523c32fa040
positions 234 bae79ea5a8d567490e4c0630dd23acd49bfb7e87ab238b6f7b839bcbd6c6cc83 22201cecb00116c08fec423090f0d9b8fc1f03e582565b61b287e566ad3b50f2
scan 71 e63d24f50f107e258c78367bfad00b8f86b34aabd939903f71c9fdc6006f1045 a5c4d853f866341a65cfad4a20ed62aa5d22d883abd5f79df0fe1f4308d2bcf9
walk 220 4dfa3aa0b73a83d25f823127ead7f1a16662648702283cea46a8c9ebb1873477 9f64d686e39dc8590cb6019919c55c7cd96c51f482e6f22f128864cb53fa110e
append 236 d24da32bf072a070d2005c0de848bc43614cf982c826ff6098e7176f4ff2d80f 1225b266fffde4d78d75084d48c8858bcc0dcd81471aee4c4660873aa3201c39
zero 198 0a0b67ffd20f29a57cde2d62ae36038e2357a6519f31c233a613489384567b01 67e94b25c7e7100ac3f0fd4d9bce70d4a24306f7504d509afcbe09eea71a7df9
project 221 5489058b567964e4f8fadf851146465a960de7753f4e59cff3bf65f6e5f8d497 84fa408d3a48a95c42e94f5f410a1cfe178ab1fe657a29fc50df685f6f724c4c
slots 233 6e283b154e37cb798beacf9d82f051c196d5ff5e9d9703a593a12850c6cc4a90 5bc201e8bcce11c62196e258da21bda7eeb12ff3784e0f16be8fee1e406538eb
complete 279 f0a708527382f928f4023c1f6fb807162f96f5b34855d5fa96cfb11c0df933f5 3b8a2c413bead2b8134dd3fa2e6707152be597daa51dd26ca10b2e91ba6057fc
CASES

# Test reference resolution and the selected set entry on the same graph.
sed '/    let refs =/,$d' "$root/$P/imports.rs" > "$W/probe/selected.rs"
cat >> "$W/probe/selected.rs" <<'RS'
    println!("loaded {name} {}", graph.imports().summaries().len());
    println!("references {}", check_module_references(&graph)?.iter().count());
    let (arena, origins) = mizar_checker::source_sequent::check_module_set_algorithm(&graph)?;
    println!("typed {} {}", arena.len(), origins.len());
    Ok(())
}
RS
printf '[[bin]]\nname="selected"\npath="selected.rs"\n' >> "$W/probe/Cargo.toml"
(cd "$W/probe" && cargo build --locked --offline --bin selected)
mkdir -p "$W/strict/src"
cp "$W/strict.toml" "$W/strict/Cargo.toml"
touch "$W/strict/src/lib.rs"
(cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,positions,readings,leaves,rows,tables,occurrences,scan,walk,spellings,append,terms,reference,check}.miz "$W/strict/src/")
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/{syntax,parsing}.miz "$W/strict/src/")
cd "$W/strict"
cargo generate-lockfile --offline
mod=tests.parsing.subsettrans
while read -r entry imports refs; do
  probe "strict-$entry" selected "$mod.$entry" algorithms.unsupported_source_types \
    "loaded $mod.$entry $imports" "references $refs"
done <<'ENTRIES'
whole 12 504
terms 22 427
reference 23 377
check 24 118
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

# Neither a nonexistent invariant citation nor an assertion citation can
# disappear silently. Do this after the ordinary checks of unedited inputs.
for kind in invariant assert; do
  case $kind in
    invariant) edit='s/by PilotCursorVisit;/by NoSuchVisit;/' ;;
    assert) edit='s/by PilotCursorVisit, PilotTracksDef;/by NoSuchVisit, PilotTracksDef;/' ;;
  esac
  sed "$edit" "src/$P/terms.miz" > "src/$P/wrong.miz"
  probe "missing-$kind" refs "$mod.wrong" 'references: name.unresolved: NoSuchVisit'
  mv "src/$P/wrong.miz" "$W/missing-$kind.miz"
done
