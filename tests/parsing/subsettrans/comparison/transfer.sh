# #60. Same processor, snapshot, source-site selection and release API as #103.
# Keep all unchanged sources and replace the four extensions in the strict graph.
format=indexed
cp -r "$W/strict" "$W/current"
cd "$W/current"
cp "$repo/$P"/{scan,projections,tables,terms}.miz "src/$P/"
for path in src/{fol,foundation,source,"$P"}/*.miz; do
  rel=formal/${path#src/}
  if [[ $path = src/tests/* ]]; then rel=${path#src/}; fi
  cmp "$repo/$rel" "$path"
done
find . -type f -print0 | sort -z | xargs -0 sha256sum > "$W/current.files"
(cd "$W" && echo '5010470793fbfca6b0f71e2e8be7e34a02d299f488471816b3fe75ae1806915c  current.files' | sha256sum -c -)

probe whole refs "$mod.whole" success 0876a2d7ee3ac141c3ac1fc2b0a3b8303cda1cb1d815844ee4d95e7eaaedcca6
probe terms selected "$mod.terms" algorithms.unsupported_source_types "loaded $mod.terms 26" 'references 1076'
probe reference refs "$mod.reference" success a9b0f99636dd5d0aab644eef1de8825755f28ed3e0ab64fd59bf23c305745540
probe check refs "$mod.check" success 4f0328eca1c10b15fcaf7138adb231b074426d0a70fe41d4b9c7e99ea1240677

# Check complete producers separately. Keep local and imported transcripts,
# including the Kernel's indexed proof steps in the imported case.
while read -r module flat linked; do
  files=(src/fol/syntax.miz)
  if [[ $module != scan ]]; then
    files+=(src/foundation/{integers,collections,data}.miz src/source/syntax.miz)
  fi
  if [[ $module = tables ]]; then files+=("src/$P/rows.miz"); fi
  sed '/^import /d' "${files[@]}" "src/$P/$module.miz" > "$W/unit/src/sample.miz"
  (cd "$W/unit" && probe "flat-$module" direct sample success "$flat")
  probe "linked-$module" imported "$mod.$module" success "$linked"
done <<'HASHES'
scan ec578200ed92e92d50d0c4ac609e34bacb883876275cde36a420f7e319967f27 071eb4f56a6830ef9f466251d08134d59bdad8e71056532a8375de46b6fa68ab
projections feabe22edb35e54efac39b0727f3b14cdb44b05a0a6054a6e246fed9d9b6bc7c efb0b3313c2bafa41a635adb5ec5cf22795c31849363159770a14ca61fd801d8
tables 7e0fe3968cb346844fb2629af8b3669670b3ea66833e541abd1e0b3b6e917da4 14465c44ea845a936213de5ad38d5b07add4a8d6520c898803a003a773ca46a9
HASHES

# Never infer a proof from resolution, successful collection or a failure
# at a different stage. Compare the complete transcript at the end too.
site_check() {
  local id=$1 at=$2 expected=$3 rc=0
  "$W/target/debug/application" "$mod.terms" "$at" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  {
    echo "$id ($rc)"
    cat "$W/$id.out" "$W/$id.err"
  } | tee -a "$W/transfer.txt"
  if [[ $expected = success ]]; then
    [[ $rc = 0 && ! -s $W/$id.err ]]
    grep -Fxq 'release accepted' "$W/$id.out"
  else
    [[ $rc = 1 ]]
    printf 'Error: "%s"\n' "$expected" | cmp - "$W/$id.err"
  fi
}

unsupported=subset.source.unsupported_or_inconsistent
unproved=kernel.theorem.unproved
site_check prewrite 26256 success
site_check cuts 18294 success
site_check word 19918 success
site_check write 26466 success
site_check binding 26773 success
while read -r id offset reason; do
  site_check "$id" "$offset" "${reason:-$unsupported}"
done <<'OPEN'
coordinates 11258
split 11574
projection 12017
scale 18044
scaled-member 18227 checker.operand-type
limits 18389
split-member 19823 checker.operand-type
consistent 20065 checker.definition.citation
tags 25798
written-member 26389 checker.operand-type
postwrite 26570
chosen-member 26669
bound 26923
OPEN
sha256sum -c --quiet "$W/current.files"

# Change one file at a time. Each call starts with a fresh resolver.
cp -r "$W/current" "$W/controls"
cd "$W/controls"
change() {
  local file="src/$P/$4.miz"
  sed "$5" "$W/current/$file" > "$file"
  if cmp -s "$W/current/$file" "$file"; then echo "unchanged $1" >&2; exit 1; fi
  site_check "$1" "$2" "$3"
  cp "$W/current/$file" "$file"
}

while read -r id at module label left right edit; do
  change "$id-uncited" "$at" "$unsupported" terms "s/ by $label;/;/"
  change "$id-argument" "$at" "$unproved" terms "/$right(/$edit"
  change "$id-false" "$at" "$unproved" terms "/assert $left(/s/ =/ <>/"
  change "$id-open" "$at" checker.definition.citation "$module" "s/^theorem $label:/open theorem $label:/"
done <<'SITES'
cuts 18294 scan PilotCutTransfer pilot_scaled pilot_limited s/pilot_limited(four, five, six)/pilot_limited(four, five, four)/
word 19918 projections PilotWordTransfer pilot_split_words pilot_token_words s/kind, name)/kind, kind)/
write 26466 tables PilotWriteTransfer pilot_writes pilot_hits s/pilot_hits(g, a, t, p, row)/pilot_hits(g, a, t, p, previous)/
binding 26773 tables PilotBindingTransfer pilot_chosen pilot_bound_rows s/tag, o, s/tag, s, o/
SITES

# Break an actual dependency while leaving the site and candidate unchanged.
change cuts-law 18294 "$unproved" scan '/^theorem PilotCutTransfer:/,/^end;$/s/thus thesis by PilotCuts;/thus thesis;/'
change word-law 19918 "$unproved" projections 's/thus thesis by PilotTokenProjection;/thus thesis;/'
change write-law 26466 "$unproved" tables 's/thus thesis by PilotOpenRowNonzero;/thus thesis;/'
change binding-law 26773 "$unproved" tables 's/thus thesis by Serial, PilotBindingDef;/thus thesis by Serial;/'
change prewrite-proof 26256 "$unproved" tables '/^theorem PilotOpenRowNonzero:/,/^end;$/s/Empty, FolZeroDef/Empty, FolPairDef/'

# Refuse weakened support or a wrong result in the mathematical consumers.
change no-scale 18294 "$unproved" scan '/^theorem PilotScaledLimits:/,$s/(pilot_scale four, five, six)/four = four/g'
change no-inner 19918 "$unproved" projections '/^theorem PilotReadPayload:/,$s/ & (pilot_split r, kind, word)//g'
change reset 26466 "$unproved" tables '/^theorem PilotWrittenBinding:/,$s/r = pilot_open_row(g, a, t, p)/r = fol_zero/g'
change swapped 26773 "$unproved" tables '/^theorem PilotWrittenBinding:/,$s/pilot_serial k, o, s, p/pilot_serial k, s, o, p/g'

# Sensitivity limits. The API does not read the preceding state. Keep the
# offsets fixed, even when replacing the RHS by a shorter expression.
change reset-program 26466 success terms 's/row := pilot_open_row(g, a, t, p);/row := fol_zero;                  /'
change swapped-program 26773 success terms 's/var p := s;/var p := o;/;s/do p := o; end;/do p := s; end;/'
sha256sum -c --quiet "$W/current.files"
cmp "$W/transfer.txt" "$repo/$P/comparison/transfer-160.txt"
