# Sourced by imports.sh. Test the archived comparison provider without
# changing either manifest in the repositories. Keep the strict Algorithm
# package separate from these source proofs.
format=indexed
B=20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab
echo "$B" > "$W/base.rev"
mkdir "$W/base"
git -C "${BASE:?set BASE to the Base repository}" archive "$B" | tar -xC "$W/base"
printf '\n[dependencies]\nbase = { path = "../base/foundation" }\n' >> Cargo.toml
cargo generate-lockfile --offline
(cd "$root" && cp --parents "$P"/{rows,tables,occurrences,spellings,scan,walk,columns,unique,project,slots,append,complete,zero}.miz "$D/")
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data,base_graph}.miz source/syntax.miz "$D/")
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
    base_graph)
      file=src/foundation/base_graph.miz
      mod=foundation.base_graph
      files=("$rel" "$fol" "$file") ;;
    scan) files=("$fol" "$file") ;;
    occurrences) files=("${libs[@]}" "${tables[@]}") ;;
    unique|append) files=("${libs[@]}" "${tables[@]}" "$file") ;;
    project) files=("$rel" "${libs[@]}" "src/$P/spellings.miz" "$file") ;;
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
      control false-some '/^theorem EmptySequence:/,/^proof$/s/lib_none/lib_some(fol_zero)/'
      control wrong-enumerator '/^theorem AbsentIsNone:/,$s/take fol_zero, fol_zero;/take fol_one, fol_zero;/' ;;
    base_graph)
      control swapped 's/holds a = c \& b = d/holds a = d \& b = c/'
      control lost-range '/^theorem PlanGraphLookup:/,/^end;/s/, GraphRangeDef;/;/'
      control no-top '/^theorem PlanBoundaryDomain:/,/^proof$/s/i in n or i = n/i in n/' ;;
    scan)
      control no-successor 's/by Given, FolSuccessorDef;/by Given;/' ;;
    occurrences)
      control no-agreement 's/by Valid, Other, Agreement,/by Valid, Other,/'
      control no-extrema 's/by Bounds, FolZeroDef,/by FolZeroDef,/' ;;
    unique)
      control no-graph 's/, FolGraphDef, FolValueDef;/, FolValueDef;/' ;;
    project)
      control wrong-field 's/pilot_dictionary(V, I.nodes, I.tokens,/pilot_dictionary(V, I.nodes, I.nodes,/'
      control missing-provider '/^theorem PilotProviderReadings:/,/^  Every:/s/u10, h)/u7, h)/'
      control missing-client '/^theorem PilotClientReadings:/,/^  Every:/s/u13, h)/u9, h)/'
      control mixed-graph '/^  func PilotDictionaryDef:/,/^end;/s/unordered_pair(g, g)/unordered_pair(f, f)/' ;;
    slots)
      control wrong-child '/^theorem PilotInputCandidate:/,/^  by /s/b = t/b = g/'
      control no-token '/^theorem PilotCodeUnique:/,/^end;/s/by Other, SrcTokenDef;/by Other;/'
      control extra-group '/^theorem PilotGroupLists:/,/^proof$/s/src_seq1(g)/src_seq2(g, h)/'
      control odd 's/ \& e <> five//'
      control missed-last '/^theorem PilotVisitDomain:/,/^proof$/s/or (u = i \& e = j)//'
      control empty-hit '/^theorem PilotSeenExactly:/,/^  Only:/s/ \& w <> fol_zero//' ;;
    append)
      control no-preservation '/^theorem PilotAppendFits:/,/^  Copy:/s/pilot_preserved R, n, T/pilot_preserved R, n, R/'
      control no-last '/^theorem PilotAppendFits:/,/^  Copy:/s/ \& (fol_value T, n, x)//' ;;
    complete)
      control lost-identity 's/by Triple, PilotOpenRowDef;/by Triple;/'
      control wrong-plain '/^  pred PilotRequiredDef:/,/^end;/s/r = fol_zero/r = a/'
      control empty-family '/^theorem PilotAllTables:/,/^  Some:/s/i in n \& //' ;;
    zero)
      control phantom '/^theorem PilotZeroGraph:/,/^proof$/s/i = fol_zero/i = fol_one/'
      control wrong-shape '/^  Shape:/,/^  Graph:/s/take fol_zero, fol_zero;/take fol_one, fol_zero;/' ;;
  esac
done <<'CASES'
examples 118 23e550abe6baeb5aa1bd74cd5b2780ca1b1c14cd39ce1d66fe5e55570b642145 4888be5247805da31a6b375efcf770272ce7b4098a9a981fe03e221b8aaaff5a
base_graph 68 b099f1e858981a41fdc8f00e142594bf869edb945b66a17eed488f31e309a987 daa23b385c7ef6b7099352d62c75f17d66ca3671a956c058f14d3d52bf5131e6
scan 66 bf21f3bb5d064f2282e652da3cd983c1a152d91e781ae405f5c496cfe74fe022 29c2daf882b4745d84f7e2450869e6d6e869ffe1c09ecc14266488d46f91ac4f
occurrences 230 f819c4a0418dba3829a04d2b24dfbcb51d8cca7c207e5baa6c7758a9da3a64a9 f40531f677a5dd2298d28ff7fa3d71a9e7f73faeccbf201df78bf73f99da81a3
unique 231 56decbe8aa35a165e9e3297a5d25f0a72023e73139e29da522c2be07ee39205d 565a5616b82275162fdce41ef18bce37a11181fc7c06188f5058875f5846cd93
project 217 4b469babad8f0aebe0f3a9c8b1cabdd341e0a60db0569aa8db5121705358be0b 22f1ab3b791d178a6a1e2c480df1e0e3b4bb4cb72f495103c0fcc6b13c9ce6cc
slots 229 4bfcc94bad1dc1ef37b33f7fca4819fff0a74bf69a50282e69f5d8109aa947e3 bb9ed52e53ce4cef16f21122b3b3a2a7f249005f282f42bb08760c759d1d9edf
append 232 3f49e2a708bf63017cf3082a11bd764fa84f599164733690d83e1216c370dc0c c484f9d8beb0bdd52760c7bddcf7b03d58b47c8584bfc597d426c37e527289ea
complete 275 0690d6e7c4fd8a2d563786efff1d613d6fc51fffd6636a589b6c7ccd395a209e 4945ddda080e9c7f0b1875ae4ae6d79b3b1964e140ba36fe8e2835430394612a
zero 196 0b670e8ff63bec91843caf749a0548c45c51c7ae4be428ab734420d10906674e 4277448aea639b440deecd6061f7af1f66aa1b281f79b77e7ef1b5b3903c677e
CASES
