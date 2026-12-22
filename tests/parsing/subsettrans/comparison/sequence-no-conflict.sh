#!/usr/bin/env bash
# #60 W2. Pass a fresh probe build as in docs/pilot-w2.md.
set -euo pipefail
W=$(realpath "$1")
[[ $(cat "$W/processor.rev") = feccac0b3b0517176e1755004126e71c564f3b9f ]]
P=tests/parsing/subsettrans
F=$P/comparison/sequence_no_conflict.miz
M=tests.parsing.subsettrans.sequence_no_conflict
deps=(fol/syntax foundation/integers foundation/collections foundation/data source/syntax source/parsing)
out=$W/w2
mkdir "$out"

# Keep the exact linked files and concatenate the same declarations locally.
stage() {
  local dir=$out/$1 f
  mkdir "$dir"
  cp -R "$W/unit" "$dir/linked"
  cp -R "$W/unit" "$dir/local"
  local src=$dir/linked/src
  mkdir -p "$src"/{fol,foundation,source} "$src/$P"
  for f in "${deps[@]}"; do cp "formal/$f.miz" "$src/$f.miz"; done
  cp "$P"/{leaves,rows,tables}.miz "$src/$P"
  cat > "$src/$P/sequence_no_conflict.miz"
  (cd "$src" && cat "${deps[@]/%/.miz}" "$P"/{leaves,rows,tables,sequence_no_conflict}.miz) |
    sed '/^import /d' > "$dir/local/src/sample.miz"
  (cd "$dir/linked" && find . -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum) > "$dir/linked.files"
}

probe() {
  local dir=$1 route=$2 bin=$3 rc=0
  shift 3
  (cd "$dir/$route" && "$W/target/debug/$bin" "$@") > "$dir/$route.out" 2> "$dir/$route.err" || rc=$?
  echo "$rc" > "$dir/$route.status"
}

validate() {
  local name=$1 n=$2 dir=$out/$1 route label
  for route in local linked; do
    echo "$name $route $(cat "$dir/$route.status")"
    grep -Fx "collected $n" "$dir/$route.out"
    if [[ $name = full ]]; then
      [[ $(cat "$dir/$route.status") = 0 && ! -s $dir/$route.err ]]
      for label in PilotFunctionNoConflict PilotSequenceNoConflict PilotSequenceGetValue; do
        grep -Fq "name=$label:" "$dir/$route.out"
      done
    else
      [[ $(cat "$dir/$route.status") = 1 ]]
      printf 'Error: "kernel.theorem.unproved"\n' | cmp - "$dir/$route.err"
    fi
  done
  if [[ $name = full ]]; then
    grep -Fx "checked $n" "$dir/local.out"
    grep '^kernel 1 ' "$dir/linked.out"
    grep -Fx 'registration views 0' "$dir/linked.out"
  fi
}

check() {
  probe "$out/$1" local direct sample indexed
  probe "$out/$1" linked imported "$M" indexed
  validate "$1" "$2"
}

stage full < "$F"
check full 466

# End each invalid input at the affected theorem.
sed '/^:: PilotSlotTotal/,$d; s/pilot_function_at N, t/pilot_has N, t/g' "$F" | stage presence
sed '/^:: Apply the original/,$d
     /^theorem PilotSequenceNoConflict:/,/^  assume Input:/s/fol_sequence N, n/fol_natural n/' "$F" | stage natural
sed '/^:: Apply the original/,$d; s/by Graph, Exclude;/by Graph;/' "$F" | stage omit
sed 's/holds pc_get(N, t) = a$/holds pc_get(N, n) = a/' "$F" | stage key
check presence 464
check natural 465
check omit 465
check key 466
