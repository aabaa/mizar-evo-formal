# Sourced by imports.sh in the isolated client. No source or manifest edits
# to either Base revision. Keep the negative against the pre-module package.
format=indexed
B=20bbfe211058f566ce0ee40ddfa3b0e6cc8e38ab
echo "$B" > "$W/base.rev"
mkdir "$W"/{before,base}
git -C "${BASE:?set BASE to the Base repository}" archive e8b18b28620e8864d9b3e2708c38e61d24ae0771 | tar -xC "$W/before"
git -C "$BASE" archive "$B" | tar -xC "$W/base"
cp Cargo.toml "$W/client"
(cd "$root/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,data,base_prefix}.miz \
  source/syntax.miz "$D/")
(cd "$root" && cp --parents "$P"/{rows,tables,occurrences,spellings,scan,walk,columns,unique}.miz "$D/")
for source in before base; do
  cp "$W/client" Cargo.toml
  printf '\n[dependencies]\nbase = { path = "../%s/foundation" }\n' "$source" >> Cargo.toml
  cargo generate-lockfile --offline
  if [[ $source = before ]]; then
    probe before-prefix imported foundation.base_prefix 'load: path.UnknownModule'
  fi
done

rel="$W/base/foundation/src/relations.miz"
echo "2ccec4aa046dedb0b3b47b67d0a38837c4a8694687466b7fef136a72fc0031ae  $rel" | sha256sum -c -
fol=src/fol/syntax.miz
libs=("$fol" src/foundation/{integers,collections,data}.miz src/source/syntax.miz)
tables=("src/$P"/{rows,tables,occurrences}.miz)
for entry in base_prefix spellings walk unique columns; do
  mod=tests.parsing.subsettrans.$entry
  path=$P/$entry.miz
  case "$entry" in
    base_prefix)
      linked=3359821edc7faebf532d3c183d5cb313f3718846961239623abcbf3c658e5b57
      direct=51615072d979403cd9c6f8d1682a8a5b4e76f7cdcc3c03cbac6837108878bbd1
      mod=foundation.base_prefix
      path=foundation/base_prefix.miz
      files=("$rel" "$fol")
      count=66
      cases=(no-range no-product no-intersection no-pair no-unordered wrong-cut) ;;
    spellings)
      linked=cba65f58a6ac71b03a11f1aefdff0a004b9b879651079973203f15eea3d36af4
      direct=d55feda7a7fd33df2c41a3abc825c6f1ccb7e832f6b99298ba90eb675a3abacd
      files=("$fol")
      count=70
      cases=(provider-word client-word foreign-use ambiguity) ;;
    walk)
      linked=7c921b581313737d7e7b2c44df6b7b6afe0f131e0b6768ce4292d295cf55ba70
      direct=6a45bc93fa07ac7cd9e5cd0ae4c94f201041818866bbf87473246decead43daf
      files=("${libs[@]}" "src/$P"/{scan,spellings}.miz)
      count=216
      cases=(wrong-anchor absent duplicate empty-last reset client-end) ;;
    unique)
      linked=33752ee920feca3bebd6632131bedbd97a04239f10ff8b765989c71c87b6a697
      direct=30c95cc8b9475bd17bac24164d8d6718a02fc92f1bf0b8196565f84068ab1055
      files=("$rel" "${libs[@]}" "${tables[@]}")
      count=237
      cases=(arbitrary no-left no-right off-key free-table) ;;
    columns)
      linked=cbc3735337a1a24fec93004082f699ccb8bc8b02b782d001c9b623b3bb3f26cf
      direct=62be26a5ca9ea19523dec28d8231fb679121f69c63894f88ddcd24911bb70246
      files=("$rel" "${libs[@]}" "${tables[@]}" "src/$P"/{spellings,scan,walk}.miz)
      count=267
      cases=(crossed spare tag-choice stale visit-key) ;;
  esac
  cp "src/$path" "$W/$entry.miz"
  sed '/^import /d' "${files[@]}" "src/$path" > src/sample.miz
  cp src/sample.miz "$W/local-$entry.miz"
  probe "$entry" imported "$mod" success "$linked"
  probe "local-$entry" direct sample success "$direct"
  for id in "${cases[@]}"; do
    case "$id" in
      no-range) edit='s/GraphRangeDef, //' ;;
      no-product) edit='s/, CartesianProductDef,/,/' ;;
      no-intersection) edit='s/SetIntersectionDef, //' ;;
      no-pair) edit='s/OrderedPairDef, //' ;;
      no-unordered) edit='s/, UnorderedPairDef;/;/' ;;
      wrong-cut) edit='s/cartesian_product(m,/cartesian_product(n,/' ;;
      provider-word) edit='s/^    (fol_value D, u10, h) \&$/    (fol_value D, u7, h) \&/' ;;
      client-word) edit='s/^    (fol_value D, u8, g) \&$/    (fol_value D, u6, g) \&/' ;;
      foreign-use) edit='/^  pred PilotProviderDomainDef:/,/^end;/s/i = u11/i = i/' ;;
      ambiguity) edit='/^  pred PilotWordsDef:/,/^end;/s/g <> h \&/g = g \&/' ;;
      wrong-anchor) edit='/^  pred PilotAtDef:/,/^end;/s/fol_value A, e, a/fol_value U, e, a/' ;;
      absent) edit='/^theorem PilotThreeVisits:/,/^  Cases:/s/q in V \& //' ;;
      duplicate) edit='s/pilot_visit B, h, c, m, r/pilot_visit B, f, c, m, r/' ;;
      empty-last) edit='/^theorem PilotThreeVisits:/,/^  Cases:/s/ \& c <> fol_zero//' ;;
      reset) edit='s/fol_one, fol_zero, r, m)/fol_one, fol_zero, r, fol_zero)/' ;;
      client-end) edit='/^  pred PilotClientTraceDef:/,/^end;/s/fol_one, fol_zero, r, r)/fol_one, fol_zero, r, m)/' ;;
      arbitrary) edit='/^  Law:/,/^    Forward:/s/pilot_agree R, T, n/fol_sequence R, n/g' ;;
      no-left) edit='/^  Law:/,/^    Forward:/s/(fol_sequence R, n) \& //g' ;;
      no-right) edit='/^  Law:/,/^    Forward:/s/ (fol_sequence T, n) \&//' ;;
      off-key) edit='s/not p in fol_zero implies/p in fol_zero implies/g' ;;
      free-table) edit='/^  Families:/,/^    Tables:/s/pilot_tables F, A, n/pilot_tables F, F, n/g' ;;
      crossed) edit='s/cartesian_product(X, unordered_pair(a, a))/cartesian_product(X, unordered_pair(b, b))/' ;;
      spare) edit='s/(pilot_partition n, X, Y, Z, N)/(pilot_partition n, X, Y, Z, Z)/g' ;;
      tag-choice) edit='s/k = src_object \& p = o/k = src_object \& p = p/g' ;;
      stale) edit='s/take src_var, g, b, t, src_notation;/take src_var, g, a, t, src_notation;/' ;;
      visit-key) edit='/^theorem PilotScanRow:/,$s/pilot_uses(n, V, D, h)/pilot_uses(n, V, D, g)/g' ;;
      *) exit 2 ;;
    esac
    sed "$edit" "$W/$entry.miz" > "$W/$id.miz"
    if cmp -s "$W/$id.miz" "$W/$entry.miz"; then echo "unchanged $id" >&2; exit 1; fi
    cp "$W/$id.miz" "src/$path"
    probe "$id" imported "$mod" kernel.theorem.unproved "loaded $mod" "collected $count"
  done
  cp "$W/$entry.miz" "src/$path"
done
