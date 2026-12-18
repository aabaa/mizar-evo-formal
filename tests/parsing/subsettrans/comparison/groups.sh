# #60. Keep the #106 package intact. Add the strict inversions and hit sites.
log=groups
original=$W/groups
cp -r "$W/matched" "$original"
cd "$original"
base107=28eeb8c20c666a2ede8099c2ada5d26ded3ab613
git -C "$repo" archive "$base107" "$P"/{terms,binding,singleton}.miz | tar -xC src
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  git -C "$repo" show "$base107:$rel" | cmp - "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/groups.files"
(cd "$W" && echo 'df853b9ad9406be12a6d002decc6f2f8680a3869fe84c6f5f23264cee48d5e98  groups.files' | sha256sum -c -)

if [[ $2 = --pilot-classification ]]; then
  source "$repo/$P/comparison/classification.sh"
  return
fi

probe terms selected "$mod.terms" algorithms.unsupported_source_types "loaded $mod.terms 28" 'references 1209'
probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677
probe linked-scan imported "$mod.scan" success 071eb4f56a6830ef9f466251d08134d59bdad8e71056532a8375de46b6fa68ab
common=(src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz "src/$P"/{leaves,rows,tables,occurrences,append}.miz)
sed '/^import /d' "${common[@]}" "src/$P"/{projections,singleton}.miz > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe local-singleton direct sample success 12d74cd2aafd0eaa72ff2013175b3cb4561b84817e10d5a6d513047b8954538b)
probe linked-singleton imported "$mod.singleton" success a442782065c8a18c137571f7318ae32ffa18dd7c99ea9cccddf7b538376ceb9a
sed '/^import /d' "${common[@]}" "src/$P"/{spellings,readings,coverage,reach,binding}.miz > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe local-binding direct sample success 04c27d5df641dda066cc6050b2e3673c7e30e9b9ce5f663d69a4a1405e98800c)
probe linked-binding imported "$mod.binding" success fe123c1fefb38a0e69113e3b552ff8b9b398bf616a72cdb44be11747b15a8f27
for entry in cursor whole terms; do
  probe "source-$entry" imported "$mod.$entry" "$unsupported" "loaded $mod.$entry"
done
(
  unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS
  export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/package-target"
  rc=0
  cargo mizar verify --locked --offline > "$W/verify.out" 2> "$W/verify.err" || rc=$?
  echo "$rc" > "$W/verify.status"
  [[ $rc = 1 && ! -s $W/verify.out ]]
  echo 'cargo mizar: formal: source.parsing: kernel.definition.existence' | cmp - "$W/verify.err"
)

site_check coordinates 11204 "$unsupported"
site_check exact 11308 "$unsupported"
site_check split 11378 "$unsupported"
site_check node-projection 11589 "$unsupported"
site_check projection 11821 "$unsupported"
site_check scale 17848 "$unsupported"
site_check scaled-member 18031 "$unsupported"
site_check cut 18098 success
site_check limits 18193 "$unsupported"
site_check split-member 19627 "$unsupported"
site_check word 19722 success
site_check length 22605 "$unsupported"
site_check lookup 22681 "$unsupported"
site_check value 22806 "$unsupported"
site_check client 22945 "$unsupported"
site_check provider 23409 "$unsupported"
site_check outer 23932 "$unsupported"
site_check inner 24250 "$unsupported"
site_check prefix 24681 "$unsupported"
site_check group 28048 "$unsupported"
site_check group-read 28254 "$unsupported"
site_check group-row 28410 "$unsupported"
site_check child-list 28732 "$unsupported"
site_check child-read 28969 "$unsupported"
site_check matched-child 29240 "$unsupported"
site_check type-get 29386 "$unsupported"
site_check type-read 29542 "$unsupported"
site_check type-projection 29639 "$unsupported"
site_check site-tag 29824 "$unsupported"
site_check classification 30144 "$unsupported"
site_check alias 30341 "$unsupported"
site_check selection 30472 success
site_check prewrite 30699 success
site_check write-member 30832 success
site_check write-equality 30909 success
site_check postwrite 31013 success
site_check separation 31127 "$unsupported"
site_check chosen 31176 "$unsupported"
site_check binding-equality 31280 success
site_check binding 31430 "$unsupported"
sha256sum -c --quiet "$W/groups.files"

cp -r "$original" "$W/control"
cd "$W/control"
# Keep the unclassified default, zero and swap controls on this exact source.
reset='s/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'
swap='s/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'
change reset-member 30832 "$unproved" terms "$reset"
change reset-post 31013 "$unproved" terms "$reset"
change reset-binding 31430 "$unsupported" terms "$reset"
change swapped-selection 30472 "$unproved" terms "$swap"
change reversed-selection 30472 success terms "$swap;s/pilot_selection(tag, o, s)/pilot_selection(tag, s, o)/"
change swapped-member 30832 success terms "$swap"
change swapped-post 31013 success terms "$swap"
change swapped-binding 31430 "$unsupported" terms "$swap"
change other-tag-selection 30472 success terms '503s/pc_tag(pc_get(I.nodes, t))/fol_zero                  /'
change direct 31430 "$unsupported" terms '521s/PilotMatchedBinding/PilotSelectionBinding/'
change flat-binding 31430 "$unsupported" terms '520s/pc_tag(pc_get(I.nodes, t))/tag/;521s/PilotMatchedBinding/PilotSelectionBinding/'
# Both original memberships use p, but only the first precedes p := s.
later='508s/:: Instantiate the row theorem/p := s; :: Instantiate the row/'
change later-selection 30472 success terms "$later"
change later-member 30832 success terms "$later"
change later-post 31013 success terms "$later"
change later-binding 31430 "$unsupported" terms "$later"
# Repeat the selection checkpoint immediately before the constructor proof.
again='509s/:: .*/assert p in pilot_selection(tag, o, s) by PilotSelectionDef;/'
change at-join 30622 success terms "$again"
change after-overwrite 30622 "$unproved" terms "$later;$again"
change false-prior 30699 "$unproved" terms '510s/<>/= /'
change false-transfer 31013 "$unproved" terms '510s/<>/= /;514s/<>/= /'
change intervening-write 31021 "$unsupported" terms '511s/row :=/p := s; row :=/'
change stale 31013 "$unproved" terms '511s/row := pilot_open_row(g, a, t, p);/row := row;                       /'
change old-zero 31013 "$unproved" terms '514s/<>/=/'
old='510,511s/, p)/, row)/'
change old-argument 31017 success terms "$old"
change new-argument 30836 "$unproved" terms "$old;512s/, p, row)/, row, row)/"
change wrong-member 30832 "$unproved" terms '512s/p, row)/p, tag)/'
change independent-post 31013 success terms '512s/p, row)/p, tag)/'
sha256sum -c --quiet "$W/groups.files"
cmp "$W/groups.txt" "$repo/$P/comparison/groups.txt"

# Negative inputs change one premise or conclusion. Refuse earlier failures.
cp -r "$original" "$W/adverse"
cd "$W/adverse"
challenge() {
  local file="src/$P/$2.miz"
  sed "$4" "$original/$file" > "$file"
  if cmp -s "$original/$file" "$file"; then echo "unchanged $1" >&2; exit 1; fi
  probe "$1" imported "$mod.$2" "$unproved" "loaded $mod.$2" "collected $3"
  cp "$original/$file" "$file"
}
read_goal='/^theorem PilotGroupRead:/,/^proof$/'
read_input='/^theorem PilotGroupRead:/,/^  Present:/'
challenge no-index singleton 322 "${read_input}s/i in n/i = i/"
challenge no-get singleton 322 "${read_input}s/(pilot_get L, i, g)/g = g/"
challenge bad-client singleton 322 "${read_goal}s/i = fol_zero \& g = client/i = fol_one \& g = client/"
challenge bad-outer singleton 322 "${read_goal}s/g = outer/g = inner/"
challenge bad-inner singleton 322 "${read_goal}s/g = inner/g = outer/"
challenge other-coordinate singleton 322 '/^theorem PilotCoordinates:/,/^proof$/s/coordinates p, x, y/coordinates p, y, x/'
challenge other-domain singleton 322 '/^theorem PilotExactDomain:/,$s/pilot_rows(R, n)/pilot_rows(R, fol_zero)/g'
challenge no-domain binding 329 '/^theorem PilotStoredNode:/,/^  Bound:/s/(pilot_exact N)/N = N/'
challenge wrong-key binding 329 '/^theorem PilotStoredNode:/,/^  Bound:/s/(pilot_get N, t, z)/(pilot_get N, n, z)/'
challenge no-type binding 329 '/^theorem PilotTypeLookup:/,/^  Inner:/s/(pilot_type_data N, t, b, v, site, S)/t = t/'
type_goal='/^theorem PilotTypeLookup:/,/^proof$/'
challenge no-field binding 329 "${type_goal}s/(pilot_type_projection r, b, v, S, k)/k = k/"
challenge inner-tag binding 329 "${type_goal}s/site = fol_one implies k = src_object/site = fol_one implies k = src_notation/"
challenge outer-tag binding 329 "${type_goal}s/site <> fol_one implies k = src_notation/site <> fol_one implies k = src_object/"
challenge no-scale scan 94 '/^theorem PilotScaledLimits:/,/^  Same:/s/(pilot_scale four, five, six)/four = four/'
sha256sum -c --quiet "$W/groups.files"

# Two program points and two serials. Test nonbinding and its negation.
sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz \
  "src/$P"/{rows,tables}.miz "$repo/$P/comparison/reassigned.miz" > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe reassigned-flat direct sample success 36e2ad41169e1ef6c1ca0c605b62105447cc16a409d5557ddc54bbc13a0a700f)
# Standalone source control. No changes to #106's serials module.
reassigned="src/$P/reassigned.miz"
cp "$repo/$P/comparison/reassigned.miz" "$reassigned"
probe reassigned imported "$mod.reassigned" success d766afded667d0ed945425865333e51d8c96e4be5215386c181441fdc5aba0fd
sed 's/not (pilot_binding/(pilot_binding/' "$repo/$P/comparison/reassigned.miz" > "$reassigned"
probe mixed imported "$mod.reassigned" "$unproved" "loaded $mod.reassigned" 'collected 225'
