# #60. Keep #106 and #107 independently replayable before staging this graph.
log=classification
original=$W/fields
cp -r "$W/groups" "$original"
cd "$original"
cp "$repo/$P"/{terms,binding,singleton}.miz "src/$P/"
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  cmp "$repo/$rel" "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/fields.files"
(cd "$W" && echo 'a09dbc0b63176da1df62116e34a497809074f483d7aa6bb846c02816abb2e59f  fields.files' | sha256sum -c -)

probe terms selected "$mod.terms" algorithms.unsupported_source_types "loaded $mod.terms 28" 'references 1245'
probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677
common=(src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz
  "src/$P"/{leaves,rows,tables,occurrences,append,projections,singleton}.miz)
sed '/^import /d' "${common[@]}" > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe local-singleton direct sample success 52f6c7873724416bb2cfe562256a26d5060bb034f70bb2b9a107ab502fecd75e)
probe new-singleton imported "$mod.singleton" success f2313ce9b14755f0c68697d3a434bc511a4f40dd28f6bc1016cd852117ce3685
sed '/^import /d' "${common[@]}" "src/$P"/{spellings,readings,coverage,reach,binding}.miz > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe local-binding direct sample success 09fc01c1025beb1fa0bfa90c469c18f8e69b0f1cc45b361b24dabd8b17da8415)
probe new-binding imported "$mod.binding" success 6e87d91a734f9b89b7a7d1251af1affbad0dc5a93921822b25889707d299df4e
probe source-terms imported "$mod.terms" "$unsupported" "loaded $mod.terms"
(
  unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS
  export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/package-target"
  rc=0
  cargo mizar verify --locked --offline > "$W/verify.out" 2> "$W/verify.err" || rc=$?
  echo "$rc" > "$W/verify.status"
  [[ $rc = 1 && ! -s $W/verify.out ]]
  echo 'cargo mizar: formal: source.parsing: kernel.definition.existence' | cmp - "$W/verify.err"
)

site_check split 11378 "$unsupported"
site_check node-projection 11589 "$unsupported"
site_check projection 11838 "$unsupported"
site_check scale 17865 "$unsupported"
site_check scaled-member 18048 "$unsupported"
site_check cut 18115 success
site_check limits 18210 "$unsupported"
site_check split-member 19644 "$unsupported"
site_check word 19739 success
site_check client-prefix 22236 "$unsupported"
site_check provider-prefix 22834 "$unsupported"
site_check length 24222 "$unsupported"
site_check lookup 24313 "$unsupported"
site_check value 24438 "$unsupported"
site_check client 24527 "$unsupported"
site_check provider 24877 "$unsupported"
site_check prefix 25574 "$unsupported"
site_check group 28990 "$unsupported"
site_check group-read 29300 "$unsupported"
site_check selectors 29456 "$unsupported"
site_check child-read 29591 "$unsupported"
site_check child 29765 "$unsupported"
site_check matched-child 30101 "$unsupported"
site_check type-get 30247 "$unsupported"
site_check site-tag 30403 "$unsupported"
site_check classification 30921 "$unsupported"
site_check alias 31118 "$unsupported"
site_check selection 31249 success
site_check prewrite 31476 success
site_check write-member 31609 success
site_check write-equality 31686 success
site_check postwrite 31790 success
site_check separation 31904 "$unsupported"
site_check chosen 31953 "$unsupported"
site_check binding-equality 32057 success
sha256sum -c --quiet "$W/fields.files"

cp -r "$original" "$W/control"
cd "$W/control"
# Retry in this order. A collection stop is never a negative proof result.
nested='530s/PilotMatchedBinding/PilotSelectionBinding/'
flat="529s/pc_tag(pc_get(I.nodes, t))/tag/;$nested"
change flat-binding 32207 "$unsupported" terms "$flat"
change nested-binding 32207 "$unsupported" terms "$nested"
site_check binding 32207 "$unsupported"

# Both normal exits must establish selection. Recheck at the same
# checkpoint after overwriting the selected value on either arm.
later='517s/:: Instantiate the row theorem/p := s; :: Instantiate the row/'
again='518s/:: .*/assert p in pilot_selection(tag, o, s) by PilotSelectionDef;/'
change at-join 31399 success terms "$again"
change later-selection 31249 success terms "$later"
change later-member 31609 success terms "$later"
change later-post 31790 success terms "$later"
change after-overwrite 31399 "$unproved" terms "$later;$again"
change after-object 31399 "$unproved" terms "${later/p := s/p := o};$again"
change later-flat 32207 "$unsupported" terms "$later;$flat"
change later-nested 32207 "$unsupported" terms "$later;$nested"
change later-binding 32207 "$unsupported" terms "$later"
reset='s/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'
swap='s/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'
change reset-member 31609 "$unproved" terms "$reset"
change reset-post 31790 "$unproved" terms "$reset"
change reset-binding 32207 "$unsupported" terms "$reset"
change swapped-selection 31249 "$unproved" terms "$swap"
change reversed-selection 31249 success terms "$swap;s/pilot_selection(tag, o, s)/pilot_selection(tag, s, o)/"
change swapped-member 31609 success terms "$swap"
change swapped-post 31790 success terms "$swap"
change swapped-binding 32207 "$unsupported" terms "$swap"
change other-tag-selection 31249 success terms '512s/pc_tag(pc_get(I.nodes, t))/fol_zero                  /'
change false-prior 31476 "$unproved" terms '519s/<>/= /'
change false-transfer 31790 "$unproved" terms '519s/<>/= /;523s/<>/= /'
change intervening-write 31798 "$unsupported" terms '520s/row :=/p := s; row :=/'
change stale 31790 "$unproved" terms '520s/row := pilot_open_row(g, a, t, p);/row := row;                       /'
change old-zero 31790 "$unproved" terms '523s/<>/=/'
old='519,520s/, p)/, row)/'
change old-argument 31794 success terms "$old"
change new-argument 31613 "$unproved" terms "$old;521s/, p, row)/, row, row)/"
change wrong-member 31609 "$unproved" terms '521s/p, row)/p, tag)/'
change independent-post 31790 success terms '521s/p, row)/p, tag)/'

# Processor #163's fixed object arm on this source, for a later
# comparison. The initializer and its equality change together.
fixed="512,513s/pc_tag(pc_get(I.nodes, t))/src_object                /;$flat"
change object-flat 32207 "$unsupported" terms "$fixed"
change object-no-selection 32207 "$unsupported" terms "$fixed;516s/assert/::    /"
change object-no-write 32207 "$unsupported" terms "$fixed;521s/assert/::    /"
change object-reassigned 32207 "$unsupported" terms "$fixed;$later"
change object-reset 32207 "$unsupported" terms "$fixed;$reset"
change object-swap 32207 "$unsupported" terms "$fixed;$swap"
change object-false-equality 32207 "$unsupported" terms "$fixed;513s/src_object/src_notation/;513s/  ;/;/"
sha256sum -c --quiet "$W/fields.files"

(cd "$W" && echo 'f9edcff78d109c4b81c4f6986395b54d04361745a18f735d778cfcb4bfc55478  classification.txt' | sha256sum -c -)

# Mutate the source of a required premise or the conclusion. Each
# complete producer must still collect before the Kernel refuses it.
cp -r "$original" "$W/adverse"
cd "$W/adverse"
challenge() {
  local file="src/$P/$2.miz"
  sed "$4" "$original/$file" > "$file"
  if cmp -s "$original/$file" "$file"; then echo "unchanged $1" >&2; exit 1; fi
  probe "$1" imported "$mod.$2" "$unproved" "loaded $mod.$2" "collected $3"
  cp "$original/$file" "$file"
}
group='/^theorem PilotGroupRead:/,/^proof$/'
challenge no-index singleton 325 '/^theorem PilotGroupRead:/,/^  Failed:/s/i in n/i = i/'
challenge wrong-client singleton 325 "${group}s/g, fol_two, S/g, fol_one, S/"
challenge wrong-outer singleton 325 "${group}s/g, fol_zero, S/g, fol_one, S/"
challenge wrong-inner singleton 325 "${group}s/g, fol_one, S/g, fol_two, S/"
challenge no-prefix-row singleton 325 '/^theorem PilotGroupRead:/,/^proof$/s/(pilot_group_data N, outer, fol_zero, S)/outer = outer/'
child='/^theorem PilotGroupChild:/,/^  Row:/'
challenge wrong-group binding 374 "${child}s/(pilot_get N, g, z)/(pilot_get N, t, z)/"
challenge detached-child binding 374 "${child}s/(pilot_type_data N, w,/(pilot_type_data N, g,/"
challenge no-depth-four binding 374 "${child}s/(pilot_right r3, r4)/r3 = r3/"
challenge no-child-field binding 374 "${child}s/(pilot_left r4, C)/C = C/"
challenge no-child-get binding 374 "${child}s/(pilot_get C, fol_zero, t)/t = t/"
type='/^theorem PilotTypeLookup:/,/^  Calls:/'
challenge wrong-type binding 374 "${type}s/(pilot_get N, t, z)/(pilot_get N, g, z)/"
challenge wrong-path binding 374 "${type}s/(pilot_right x, y)/(pilot_right z, y)/"
challenge no-tag-field binding 374 "${type}s/(pilot_left y, k)/k = k/"
goal='/^theorem PilotTypeLookup:/,/^proof$/'
challenge inner-tag binding 374 "${goal}s/site = fol_one implies k = src_object/site = fol_one implies k = src_notation/"
challenge other-tag binding 374 "${goal}s/site <> fol_one implies k = src_notation/site <> fol_one implies k = src_object/"
challenge detached-tag binding 374 "${goal}s/tag = k/tag = tag/"
challenge no-selection binding 374 "${goal}s/p in pilot_selection(tag, o, s)/p = p/"
challenge no-write binding 374 "${goal}s/r in pilot_writes(g, a, t, p, r)/r = r/"
challenge mixed-serial binding 374 "${goal}s/pilot_writes(g, a, t, p, r)/pilot_writes(g, a, t, s, r)/"
sha256sum -c --quiet "$W/fields.files"
