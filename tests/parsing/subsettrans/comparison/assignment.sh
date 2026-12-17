# #60. Compare #104 and the new branch checkpoint with the same processor.
format=indexed
log=assignment
source "$repo/$P/comparison/transfer-inputs.sh"
source "$repo/$P/comparison/site-check.sh"
reset='s/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'
swap='s/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'

site_check original-member 26389 success
site_check original-post 26570 success
original=$W/current
cp -r "$original" "$W/old-controls"
cd "$W/old-controls"
change old-reset-member 26389 "$unproved" terms "$reset"
change old-reset-post 26570 "$unproved" terms "$reset"
change old-reset-equality 26466 success terms "$reset"
change old-swap-equality 26773 success terms "$swap"
sha256sum -c --quiet "$W/current.files"

original=$W/revised
cp -r "$W/current" "$original"
cd "$original"
# Keep #105's exact graph and assertion offsets as the pilot advances.
baseline105=82844ae99f36e9546b9def73f66afcd759033818
for module in terms tables; do
  git -C "$repo" show "$baseline105:$P/$module.miz" > "src/$P/$module.miz"
done
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  git -C "$repo" show "$baseline105:$rel" | cmp - "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/revised.files"
(cd "$W" && echo '3b8ae8e9fa8c2f81bf4b64b51697d9b5d5fe25184aa52a693d5b191ed913374e  revised.files' | sha256sum -c -)

probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe terms selected "$mod.terms" algorithms.unsupported_source_types "loaded $mod.terms 26" 'references 1077'
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677
sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz \
  "src/$P/rows.miz" "src/$P/tables.miz" > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe flat direct sample success ff29ca3149dd74032183efcf184c3fb9ff2e21377105c3dd0b5254c7a241780c)
probe linked imported "$mod.tables" success ef51804de093531c61c3b14dc36d96a113cb66d08760e8f5b3e87cf53026629d

# Whole-package verification is a separate, earlier stop.
(
  unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS
  export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/package-target"
  rc=0
  cargo mizar verify --locked --offline > "$W/verify.out" 2> "$W/verify.err" || rc=$?
  echo "$rc" > "$W/verify.status"
  [[ $rc = 1 && ! -s $W/verify.out ]]
  echo 'cargo mizar: formal: source.parsing: kernel.definition.existence' | cmp - "$W/verify.err"
)

site_check cut 18294 success
site_check word 19918 success
site_check selection 26136 success
site_check prewrite 26363 success
site_check write-member 26496 success
site_check write-equality 26573 success
site_check postwrite 26677 success
site_check binding-equality 26819 success
site_check projection 12017 "$unsupported"
site_check limits 18389 "$unsupported"
site_check tags 25798 "$unsupported"
site_check chosen 26715 "$unsupported"
site_check binding 26969 "$unsupported"
sha256sum -c --quiet "$W/revised.files"

cp -r "$original" "$W/controls"
cd "$W/controls"
# One write, three independently selected goals.
change reset-member 26496 "$unproved" terms "$reset"
change reset-equality 26573 success terms "$reset"
change reset-post 26677 "$unproved" terms "$reset"
# Neither a missed overwrite nor a wrong initializer is sufficient.
change default 26136 "$unproved" terms 's/var p := s;/var p := o;/'
change taken 26136 "$unproved" terms 's/do p := o; end;/do p := s; end;/'
change swapped-selection 26136 "$unproved" terms "$swap"
change swapped-post 26677 success terms "$swap"
change swapped-equality 26819 success terms "$swap"
change swapped-binding 26969 "$unsupported" terms "$swap"

# Even identical pre- and post-goals require a valid cited instance.
change false-both 26677 "$unproved" terms '453s/<>/= /;457s/<>/= /'
change wrong-prior 26677 "$unproved" terms '453s/PilotOpenRowNonzero/PilotSlotTotal     /'
change broken-prior 26677 "$unproved" tables '/^theorem PilotOpenRowNonzero:/,/^end;$/s/Empty, FolZeroDef/Empty, FolPairDef/'
# Keep the byte offsets of later sites fixed when removing a citation.
change uncited 26677 "$unsupported" terms '453s/ by PilotOpenRowNonzero/                       /'
change no-write 26677 "$unsupported" terms '454s/row := pilot_open_row(g, a, t, p);/:: no write                       /'
# The constructor is nonzero for every last argument. Requiring the same
# instance tests the current evidence rule, not falsity of that conclusion.
change other-serial 26677 "$unproved" terms '454s/, p);/, s);/'
# Old row in the RHS is sound when the preceding proof uses that old row.
change read-old 26681 success terms '453,454s/, p)/, row)/'
change stale 26677 "$unproved" terms '454s/row := pilot_open_row(g, a, t, p);/row := row;                       /'

# Break only an intervening checkpoint. Verify its failure separately.
bad='455s/p, row)/p, tag)/'
change intervening 26496 "$unproved" terms "$bad"
change independent 26677 success terms "$bad"
# The final mathematical step needs the tag and both proved memberships.
change no-tag 26136 "$unproved" tables '/^theorem PilotSelectionBinding:/,$s/(k = src_object or k = src_notation)/k = k/g'
change no-selection 26136 "$unproved" tables '/^theorem PilotSelectionBinding:/,$s/p in pilot_selection(k, o, s)/p = p/g'
change no-row 26496 "$unproved" tables '/^theorem PilotSelectionBinding:/,$s/r in pilot_writes(g, a, t, p, r)/r = r/g'
sha256sum -c --quiet "$W/revised.files"
cmp "$W/assignment.txt" "$repo/$P/comparison/assignment.txt"
