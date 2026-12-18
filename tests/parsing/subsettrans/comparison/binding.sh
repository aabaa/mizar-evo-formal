# #60. Select complete assertions in the importing pilot on 09c54809.
format=indexed
log=binding
source "$repo/$P/comparison/transfer-inputs.sh"
source "$repo/$P/comparison/site-check.sh"
original=$W/matched
cp -r "$W/current" "$original"
cd "$original"
# Preserve the signed #106 inputs and assertion offsets.
base106=58de8b751b66fa52e276261871373667543d0661
git -C "$repo" archive "$base106" "$P"/{terms,tables,binding}.miz | tar -xC src
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  git -C "$repo" show "$base106:$rel" | cmp - "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/matched.files"
(cd "$W" && echo '7d880c5f1b53591eb7f781f4817b2408ed1b596ec158b1f543dbe1d07a0aea7d  matched.files' | sha256sum -c -)

if [[ $2 = --pilot-groups || $2 = --pilot-classification ]]; then
  source "$repo/$P/comparison/groups.sh"
  return
fi

probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe terms selected "$mod.terms" algorithms.unsupported_source_types "loaded $mod.terms 27" 'references 1132'
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677
sed '/^import /d' src/fol/syntax.miz src/foundation/{integers,collections,data}.miz src/source/syntax.miz \
  "src/$P"/{leaves,rows,tables,binding}.miz > "$W/unit/src/sample.miz"
(cd "$W/unit" && probe flat direct sample success 69a074dc75853cff7b73542d1de21ca5d0026ff953c3395caab76f5cc4f697a8)
probe linked imported "$mod.binding" success f4c727787298008281646cd6be82a22e7e713a484aa1414439ece6f01bf8f7d8
(
  unset CARGO_PROFILE_DEV_OPT_LEVEL CARGO_PROFILE_DEV_DEBUG CARGO_INCREMENTAL CARGO_BUILD_JOBS
  export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/package-target"
  rc=0
  cargo mizar verify --locked --offline > "$W/verify.out" 2> "$W/verify.err" || rc=$?
  echo "$rc" > "$W/verify.status"
  [[ $rc = 1 && ! -s $W/verify.out ]]
  echo 'cargo mizar: formal: source.parsing: kernel.definition.existence' | cmp - "$W/verify.err"
)

site_check projection 12027 "$unsupported"
site_check cut 18304 success
site_check limits 18399 "$unsupported"
site_check word 19928 success
site_check group 25951 "$unsupported"
site_check child-list 26314 "$unsupported"
site_check child-read 26642 "$unsupported"
site_check matched-child 26909 "$unsupported"
site_check type-read 27055 "$unsupported"
site_check type-projection 27324 "$unsupported"
site_check classification 27509 "$unsupported"
site_check alias 27706 "$unsupported"
site_check selection 27837 success
site_check prewrite 28064 success
site_check write-member 28197 success
site_check write-equality 28274 success
site_check postwrite 28378 success
site_check separation 28492 "$unsupported"
site_check chosen 28541 "$unsupported"
site_check binding-equality 28645 success
site_check binding 28795 "$unsupported"
sha256sum -c --quiet "$W/matched.files"

cp -r "$original" "$W/controls"
cd "$W/controls"
reset='s/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'
swap='s/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'
change reset-member 28197 "$unproved" terms "$reset"
change reset-post 28378 "$unproved" terms "$reset"
change reset-binding 28795 "$unsupported" terms "$reset"
change swapped-selection 27837 "$unproved" terms "$swap"
# A different checkpoint describes the exchanged serials exactly.
change reversed-selection 27837 success terms "$swap;s/pilot_selection(tag, o, s)/pilot_selection(tag, s, o)/"
change swapped-member 28197 success terms "$swap"
change swapped-post 28378 success terms "$swap"
change swapped-binding 28795 "$unsupported" terms "$swap"
change other-tag-selection 27837 success terms '467s/pc_tag(pc_get(I.nodes, t))/fol_zero                  /'
change wrong-member 28197 "$unproved" terms '476s/p, row)/p, tag)/'
change independent-post 28378 success terms '476s/p, row)/p, tag)/'
# Isolate the predicate even without a nested term or multiple citations.
change direct 28795 "$unsupported" terms '485s/PilotMatchedBinding/PilotSelectionBinding/'
change flat-binding 28795 "$unsupported" terms '484s/pc_tag(pc_get(I.nodes, t))/tag/;485s/PilotMatchedBinding/PilotSelectionBinding/'
# The same spelling of p can denote a different state after the join.
# Replace only a comment, keeping subsequent byte offsets fixed.
later='472s/:: Instantiate the row theorem/p := s; :: Instantiate the row/'
change later-selection 27837 success terms "$later"
change later-member 28197 success terms "$later"
change later-post 28378 success terms "$later"
change later-binding 28795 "$unsupported" terms "$later"
sha256sum -c --quiet "$W/matched.files"

# Change only the hypotheses and matching assume, keeping the proof.
# Check the producer itself. The site collector never consumes this proof.
omit() {
  local input="src/$P/binding.miz"
  sed "/^theorem $2:/,/^  $3:/s/$4/$5/g" "$original/$input" > "$input"
  if cmp -s "$original/$input" "$input"; then echo "unchanged $1" >&2; exit 1; fi
  probe "$1" imported "$mod.binding" "$unproved" "loaded $mod.binding" 'collected 241'
  cp "$original/$input" "$input"
}
omit no-child PilotMatchedChild Child 'C = src_seq1(w)' 'C = C'
omit no-child-read PilotMatchedChild Child '(pilot_get C, fol_zero, t)' 't = t'
omit no-match PilotMatchedTag Read '(pilot_type_data N, t, b, v, site, S)' 't = t'
omit no-read PilotMatchedTag Read '(pilot_type_read N, n, t, z)' 'z = z'
omit no-projection PilotMatchedTag Read '(pilot_type_projection z, b, v, S, k)' 'k = k'
omit no-alias PilotMatchedBinding Classify 'tag = k' 'tag = tag'
omit no-selection PilotMatchedBinding Classify 'p in pilot_selection(tag, o, s)' 'p = p'
omit no-write PilotMatchedBinding Classify 'r in pilot_writes(g, a, t, p, r)' 'r = r'
sha256sum -c --quiet "$W/matched.files"

# These fixed-branch formulas are separate from both the program and #161.
serials="src/$P/serials.miz"
cp "$repo/$P/comparison/serials.miz" "$serials"
probe arms imported "$mod.serials" success b0fbdbc268110b5fe39ef12d64cef315062d360c9bdc53bdaa53260ea8ad0f59
for arm in src_object src_notation; do
  sed "/^theorem DistinctRows:/,/by PilotBindingDef;/s/not (pilot_binding g, a, t, $arm/(pilot_binding g, a, t, $arm/" \
    "$repo/$P/comparison/serials.miz" > "$serials"
  probe "wrong-$arm" imported "$mod.serials" "$unproved" "loaded $mod.serials" 'collected 227'
done
cmp "$W/binding.txt" "$repo/$P/comparison/binding.txt"
