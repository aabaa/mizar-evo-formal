# Restore #104 byte-for-byte for the historical #160 and #161 comparisons.
# hit-inputs.sh provides #101, with the same 25 unchanged strict sources.
cp -r "$W/strict" "$W/current"
cd "$W/current"
baseline104=10ee5ad5cd90cc5734509acbdf14948bb9a69c34
for module in scan projections tables terms; do
  git -C "$repo" show "$baseline104:$P/$module.miz" > "src/$P/$module.miz"
done
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  git -C "$repo" show "$baseline104:$rel" | cmp - "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/current.files"
(cd "$W" && echo '5010470793fbfca6b0f71e2e8be7e34a02d299f488471816b3fe75ae1806915c  current.files' | sha256sum -c -)
