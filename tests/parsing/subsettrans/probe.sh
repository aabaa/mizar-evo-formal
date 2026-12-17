#!/usr/bin/env bash
# Issue #60 only. From the Formal root, set UPSTREAM to a local mizar-evo
# repository containing O, E and N. The printed scratch root retains all runs.
set -euo pipefail
P=tests/parsing/subsettrans
W=$(mktemp -d)
echo "$W"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
O=22d63fd0673b9b00e589ef4c363f67ca350277ec
E=9a1ca42bbf29c1658fd166f067527a658d2b3b9e
N=605bc144904599b4e6d060f5b9f67861cf863134
for v in O E N; do
  U="$W/$v"
  mkdir "$U"
  git -C "$UPSTREAM" archive "${!v}" | tar -xC "$U"
  export CARGO_TARGET_DIR="$W/target-$v"
  if [[ $v != O ]]; then
    cargo build --offline --locked --manifest-path "$U/Cargo.toml" -p mizar-driver --bin cargo-mizar
  fi
  if [[ $v == N ]]; then continue; fi
  cargo build --offline --locked --manifest-path "$U/Cargo.toml" -p mizar-lsp --bin mizar
  mkdir "$W/probe-$v"
  M="$W/probe-$v/Cargo.toml"
  cat > "$M" <<EOF
[package]
name = "pilot-types"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "pilot-types"
path = "$PWD/$P/types.rs"
[[bin]]
name = "lib01-syntax-probe"
path = "$PWD/tests/capabilities/parse.rs"
[dependencies]
EOF
  for dep in frontend lexer session resolve checker core; do
    echo "mizar-$dep = { path = \"$U/crates/mizar-$dep\" }" >> "$M"
  done
  if [[ $v == E ]]; then
    cat >> "$M" <<EOF
mizar-build = { path = "$U/crates/mizar-build" }
[[bin]]
name = "pilot-imports"
path = "$PWD/$P/imports.rs"
EOF
  fi
  cp "$U/Cargo.lock" "$W/probe-$v/"
  cargo build --offline --manifest-path "$M"
  cargo build --offline --locked --manifest-path "$M"
done
unset CARGO_TARGET_DIR
# Replay the original per-file inputs before the loop proof imports changed.
mkdir "$W/history"
git archive 82b1a6057670cb3a5f87285f550f2aabad5223db formal "$P" tests/capabilities | tar -xC "$W/history"
cd "$W/history"
F=(formal/fol/syntax.miz formal/foundation/{integers,collections,data}.miz formal/source/{syntax,parsing}.miz)
A=("$P"/{head,group,words,cursor,restricted,whole,rows,terms}.miz)
mkdir -p "$W"/{input,pkg}/src
cp --parents "${A[@]}" "${F[@]}" "$W/input/src/"
cp --parents "${A[@]}" "$W/pkg/src/"
(cd formal && cp --parents "${F[@]#formal/}" "$W/pkg/src/")
for f in "${F[@]}" "${A[@]}"; do
  cmp "$f" "$W/input/src/$f"
  cmp "$f" "$W/pkg/src/${f#formal/}"
done
cat > "$W/pkg/Cargo.toml" <<'EOF'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
EOF
touch "$W/pkg/src/lib.rs"
(cd "$W/pkg" && cargo generate-lockfile --offline)
cp tests/capabilities/{identity,invalid_return}.miz "$W/input/src/"
sed 's/object/set/g' tests/capabilities/identity.miz > "$W/input/src/setid.miz"
sed 's/return a;/return b;/' tests/capabilities/identity.miz > "$W/input/src/unbound.miz"
cat > "$W/input/src/fields.miz" <<'EOF'
definition
  struct Leaf where
    field payload -> set;
  end;
end;
definition
  struct Both where
    field first_input -> Leaf;
    field second_input -> Leaf;
  end;
end;
EOF
sed 's/second_input/first_input/' "$W/input/src/fields.miz" > "$W/input/src/same.miz"

# Retain both streams and the status, including expected refusals.
run_case() {
  local name=$1 expected=$2 pattern=$3 rc=0
  shift 3
  "$@" > "$W/$name.out" 2> "$W/$name.err" || rc=$?
  echo "$rc" > "$W/$name.status"
  echo "$name ($rc)"
  cat "$W/$name.out" "$W/$name.err"
  [[ $rc == "$expected" ]]
  grep -Fq "$pattern" "$W/$name.out" "$W/$name.err"
}
for v in O E; do
  B="$W/target-$v/debug"
  (cd "$W/input"
   args=()
   for f in "${A[@]}" identity.miz setid.miz unbound.miz fields.miz same.miz; do args+=(clean "$f"); done
   for f in "${F[@]}"; do args+=(observe "$f"); done
   invalid='invalid_return.miz: ast=true diagnostics=1 recovered=0 syntax=rejected'
   run_case "$v-syntax" 0 "$invalid" "$B/lib01-syntax-probe" "$PWD" "${args[@]}" reject invalid_return.miz
   # Several O dependencies also report missing_semicolon. Check only this file.
   grep -Fx -A1 "$invalid" "$W/$v-syntax.out" |
     grep -Eq '^  Syntax\("missing_semicolon"\) .*start: 180, end: 183 '
   for f in "${A[@]}" "${F[@]}" identity.miz setid.miz unbound.miz fields.miz same.miz invalid_return.miz; do
     status=1
     reason=algorithms.unsupported_source_types
     case "$v-$f" in
       O-formal/*|*-invalid_return.miz) reason='unclean syntax' ;;
       O-*/whole.miz) reason='DuplicateDeclaration SrcInput' ;;
       O-fields.miz|O-same.miz) reason='DuplicateDeclaration Leaf' ;;
       E-same.miz) reason='DuplicateDeclaration first_input' ;;
       E-formal/*|E-fields.miz|*-*/rows.miz|*-*/words.miz) status=0; reason='collected Algorithms: []' ;;
       *-identity.miz) status=0; reason='core diagnostics=0 seeds=0' ;;
     esac
     run_case "$v-${f//\//-}" "$status" "$reason" "$B/pilot-types" "$f"
   done)
  run_case "$v-cli" 3 'filesystem build bootstrap is unavailable' "$B/mizar" build \
    --workspace "$W/pkg" --profile check --target tests.parsing.subsettrans.whole
done
(
  cd "$W/pkg"
  for v in E N; do
    for action in check build; do
      run_case "$v-$action" 1 'expected one Mizar source' env PATH="$W/target-$v/debug:$PATH" \
        cargo mizar "$action" --offline --locked
    done
  done
  B="$W/target-E/debug/pilot-imports"
  for entry in tests.parsing.subsettrans.{whole,terms} source.parsing fol.syntax; do
    run_case "$entry" 1 'load: declaration.unsupported-interface' "$B" "$entry"
  done
  # Change only the import aliases in this scratch tree.
  sed -i 's/ as FolSyntax//g' src/source/parsing.miz src/"$P"/*.miz
  run_case aliases 1 'load: path.DuplicateAlias' "$B" tests.parsing.subsettrans.whole
  sed -n '8,10p' src/fol/syntax.miz > src/zero.miz
  run_case zero 1 'load: declaration.unsupported-interface' "$B" zero
  cat > src/helper.miz <<'EOF'
definition
  let S be set;
  algorithm retain(S) -> set do return S; end;
end;
EOF
  cat > src/caller.miz <<'EOF'
import formal.helper;
definition
  let A be set;
  let v be object;
  algorithm copy_set(A,v) -> set do return retain(A); end;
end;
EOF
  run_case caller 0 'references=1' "$B" caller
  sed 's/retain(A)/retain(v)/' src/caller.miz > src/narrow.miz
  run_case narrow 1 'references: checker.operand-type' "$B" narrow
)
