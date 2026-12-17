# Never infer a proof from resolution, successful collection or a failure
# at a different stage. Compare the complete transcript at the end too.
site_check() {
  local id=$1 at=$2 expected=$3 rc=0
  "$W/target/debug/application" "$mod.terms" "$at" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  {
    echo "$id ($rc)"
    cat "$W/$id.out" "$W/$id.err"
  } | tee -a "$W/$log.txt"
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
# Run in a scratch copy, changing one producer or consumer.
change() {
  local file="src/$P/$4.miz"
  sed "$5" "$original/$file" > "$file"
  if cmp -s "$original/$file" "$file"; then echo "unchanged $1" >&2; exit 1; fi
  site_check "$1" "$2" "$3"
  cp "$original/$file" "$file"
}
