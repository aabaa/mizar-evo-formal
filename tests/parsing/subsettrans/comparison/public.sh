#!/usr/bin/env bash
# #60. From the Formal root, with UPSTREAM and BASE pointing to Git repositories.
# Ordinary Cargo check/build and observation of the emitted library on Linux x86_64.
set -euo pipefail
shopt -u nocasematch
P=tests/parsing/subsettrans
root=$PWD
V=14fcd9f1ddd8d9832c33ca3fcf0e16eb9764b6d2
B=e8b18b28620e8864d9b3e2708c38e61d24ae0771
if (( $# )); then
  [[ $# = 1 ]] || exit 2
  case "$1" in
    --baseline) V=89d537e82c50c182686f9863d20bdd937382aa26 ;;
    --set-151) V=438a5a1b990d46d474b07ac157242bff017098b5 ;;
    *) exit 2 ;;
  esac
fi
W=$(mktemp -d)
echo "$W"
echo "$V" > "$W/processor.rev"
echo "$B" > "$W/base.rev"
mkdir -p "$W"/{processor,base,bounded/src,formal/src}
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
git -C "$BASE" archive "$B" | tar -xC "$W/base"
export CARGO_TARGET_DIR="$W/target" CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_DEV_DEBUG=0
(cd "$W/processor"; cargo build --locked --offline -p mizar-driver --bin cargo-mizar)
export PATH="$W/target/debug:$PATH" CARGO_TARGET_DIR="$W/native"
[[ $(command -v cargo-mizar) = "$W/target/debug/cargo-mizar" ]]

# Compare the complete diagnostic including the stage and responsible module.
run() {
  local id=$1 rc=0 expected=$2
  shift 2
  "$@" > "$W/$id.out" 2> "$W/$id.err" || rc=$?
  echo "$rc" > "$W/$id.status"
  echo "$id ($rc)"
  if [[ $expected = fail ]]; then
    [[ $rc = 1 ]]
  elif [[ $expected = pass ]]; then
    [[ $rc = 0 ]]
  else
    [[ $rc = 1 && ! -s $W/$id.out ]]
    printf 'cargo mizar: %s\n' "$expected" | cmp - "$W/$id.err"
  fi
}

# Keep the actual set-valued pilot, its imports, contract and caller.
# The #151 slots and 23-line prefix belong to the original Algorithm module.
mkdir "$W/history"
git archive 57ead5d2d1e9c0a4fbda84a817226716aeb96534 formal "$P"/{singleton,calls}.miz |
  tar -xC "$W/history"
(cd "$W/history" && cp --parents "$P"/{singleton,calls}.miz "$W/formal/src/")
(cd "$W/history/formal" && cp --parents fol/syntax.miz foundation/{integers,collections,collection_lemmas,data}.miz \
  source/{syntax,parsing}.miz "$W/formal/src/")
cd "$W/formal"
touch src/lib.rs
cat > Cargo.toml <<'TOML'
[package]
name = "formal"
version = "0.1.0"
edition = "2021"
[package.metadata.mizar]
edition = "2026"
TOML
cargo generate-lockfile --offline
for name in full prefix; do
  reason="src/$P/calls.miz: declaration.unsupported-interface"
  if [[ $name = prefix ]]; then
    head -n 23 "$W/full" > "src/$P/singleton.miz"
    reason="fol.syntax: name.unsupported-signature"
  fi
  if [[ ${1-} = --baseline ]]; then reason="expected one Mizar source"; fi
  if [[ ${1-} = --set-151 ]]; then reason="fol.syntax: name.unsupported-signature"; fi
  cp "src/$P/singleton.miz" "$W/$name"
  for cmd in check build; do
    run "$name-$cmd" "formal: $reason" cargo mizar "$cmd" --locked --offline
  done
done

if [[ ${1-} = --set-151 ]]; then
  source "$root/$P/comparison/set.sh"
fi

# Separate Boolean example with the unmodified Base package.
cd "$W/bounded"
cat > Cargo.toml <<'TOML'
[workspace]
[package]
name = "bounded"
version = "0.1.0"
edition = "2024"
[package.metadata.mizar]
edition = "2026"
[dependencies]
base = { path = "../base/foundation" }
TOML
echo 'include!(concat!(env!("OUT_DIR"), "/generated.rs"));' > src/lib.rs
cat > build.rs <<'RS'
fn main() {
    println!("cargo::rerun-if-env-changed=MIZAR_GENERATED_RS");
    let path = std::path::PathBuf::from(std::env::var_os("OUT_DIR").unwrap());
    std::fs::write(path.join("generated.rs"), std::env::var("MIZAR_GENERATED_RS").unwrap()).unwrap();
}
RS
cargo generate-lockfile --offline
if [[ ${1-} = --baseline ]]; then
  cp "$root/$P/comparison/"{caller,singleton}.miz src/
  for cmd in check build; do
    run "$cmd" 'bounded: expected one Mizar source' cargo mizar "$cmd" --locked --offline
  done
  exit 0
fi
for id in raw stale payload private lost extra caller original; do
  cp "$root/$P/comparison/"{caller,singleton}.miz src/
  case "$id" in
    raw) sed -i 's/return present;/return raw;/' src/singleton.miz
      reason='singleton: boolean.e2_postcondition' ;;
    stale) sed -i 's/if i = last/if i = row.length/' src/singleton.miz
      reason='singleton: boolean.e2_postcondition' ;;
    payload) sed -i 's/row.entry := false/row.entry := true/' src/singleton.miz
      reason='singleton: boolean.e4_failure' ;;
    private) sed -i 's/terminating/private terminating/' src/singleton.miz
      reason='singleton: algorithms.unsupported_source_types' ;;
    lost) sed -i 's/read_after_append(i)/lost(i)/' src/caller.miz
      reason='caller: name.unresolved: lost' ;;
    extra) sed -i 's/read_after_append(i)/read_after_append(i,i)/' src/caller.miz
      reason='caller: checker.arity' ;;
    caller) sed -i 's/return present;/return i;/' src/caller.miz
      reason='caller: boolean.e2_postcondition' ;;
    original) break ;;
  esac
  run "$id" "bounded: $reason" cargo mizar build --locked --offline
done
lib="$CARGO_TARGET_DIR/x86_64-unknown-linux-gnu/debug/libbounded.rlib"
run check pass cargo mizar check --locked --offline
[[ ! -e $lib ]]
run build pass cargo mizar build --locked --offline
cat > observe.rs <<'RS'
fn main() {
    for i in [false, true] {
        let direct = bounded::singleton::read_after_append(&i);
        let imported = bounded::caller::read_present(&i);
        println!("index {i} direct {direct} imported {imported}");
    }
}
RS
run link pass rustc --edition=2024 --extern "bounded=$lib" observe.rs -o observe
run observe pass ./observe
[[ ! -s $W/observe.err ]]
cat "$W/observe.out"
cmp - "$W/observe.out" <<'EXPECTED'
index false direct true imported true
index true direct false imported false
EXPECTED
