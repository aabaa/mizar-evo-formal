# Restore #100 for the nine-file package and its first-open cut.
# Take the strict assertions and comparison controls from #101.
repo=$root
root="$W/history"
baseline=57ead5d2d1e9c0a4fbda84a817226716aeb96534
hit=1a3d1ea6e1b4de7579fa62bf04a8de0cc80dc9c0
mkdir "$root"
git -C "$repo" archive "$baseline" formal "$P" | tar -xC "$root"
git -C "$repo" archive "$hit" "$P/terms.miz" "$P/comparison" | tar -xC "$root"
site="$root/$P"
export LC_ALL=C

# Use original files and paths. Check that ordinary is unchanged from
# #100, and that strict differs from it only in terms.miz.
cp -r "$W/unit" "$W/ordinary"
D="$W/ordinary/src"
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data}.miz source/{syntax,parsing}.miz "$D/")
cp -r "$W/ordinary" "$W/strict"
cp "$root/formal/foundation/collection_lemmas.miz" "$D/foundation/"
(cd "$root" && cp --parents "$P"/{singleton,calls}.miz "$D/")
(cd "$root" && cp --parents "$P"/{head,group,words,cursor,restricted,whole,terms,reference,check,leaves,readings,positions,rows,tables,occurrences,spellings,scan,walk,append,coverage,bytes,projections,reach}.miz "$W/strict/src/")
cp -r "$W/strict" "$W/main"
git -C "$repo" show "$baseline:$P/terms.miz" > "$W/main/src/$P/terms.miz"
for pack in ordinary main strict; do
  cd "$W/$pack"
  if [[ $pack != strict ]]; then
    for path in src/{fol,foundation,source,"$P"}/*.miz; do
      rel=formal/${path#src/}
      if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
      git -C "$repo" show "$baseline:$rel" | cmp - "$path"
    done
  fi
  find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/$pack.files"
done
cd "$W"
sha256sum -c - <<'LISTS'
f84bc8f9ec430cccfc32a55a90a5bb4d089fc98735bccf7d538ecd040a6ac304  ordinary.files
f40327ae781b9b71de9590e21d2650ed0f1dd1613d0baaba547e72cbc0361c1d  main.files
6cf24892c7f4a1d3f0a101c4c4287c0d7b73e620ada9c6ac8f3031feca485b3b  strict.files
LISTS

# Keep the #101–103 replays bound to the pre-transfer strict sources.
(
  cd "$W/strict"
  for path in src/{fol,foundation,source,"$P"}/*.miz; do
    rel=formal/${path#src/}
    if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
    git -C "$repo" show "7bc6eb3b5851f590fccdcd10a5752328885b4116:$rel" | cmp - "$path"
  done
)
