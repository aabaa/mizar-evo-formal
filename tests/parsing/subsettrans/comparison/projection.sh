#!/usr/bin/env bash
# #60, processor #155. Run from the Formal root with the comparison build
# directory as $1. Exercise the actual nine-field declaration in isolation.
set -euo pipefail
W=${1:?pass the absolute directory printed by proof-checks.sh --loops-155}
src=$PWD/formal/source/syntax.miz
export PATH="$W/target/debug:$PATH"
mkdir "$W/projection"
cd "$W/projection"
export CARGO_TARGET_DIR=$PWD/target
mkdir src
sed '/^\[dependencies\]/,$d' "$W/unit/Cargo.toml" > Cargo.toml
cat > src/lib.rs <<'RS'
include!(concat!(env!("OUT_DIR"), "/generated.rs"));
RS
cat > build.rs <<'RS'
fn main() {
    println!("cargo::rerun-if-env-changed=MIZAR_GENERATED_RS");
    let code = std::env::var("MIZAR_GENERATED_RS").unwrap();
    let out = std::path::PathBuf::from(std::env::var_os("OUT_DIR").unwrap());
    std::fs::write(out.join("generated.rs"), code).unwrap();
}
RS
sed -n '547,559p' "$src" > src/records.miz
cat >> src/records.miz <<'MIZ'
definition
  let I be SrcInput;
  algorithm read_nodes(I) -> set do return I.nodes; end;
end;
MIZ
cat > src/client.miz <<'MIZ'
import .records as R;
definition
  let I be SrcInput;
  algorithm relay(I) -> set do return R.read_nodes(I); end;
end;
MIZ
cat > probe.rs <<'RS'
use formal::{Set, client, records};
fn main() {
    let zero = || Set(Default::default());
    let one = || Set(std::sync::Arc::new([zero()].into()));
    for (tokens, nodes) in [(zero(), one()), (one(), zero())] {
        let input = records::Input(zero(), zero(), zero(), zero(), zero(),
                                   tokens, Set(nodes.0.clone()), zero(), zero());
        let out = client::relay(&input);
        assert_ne!(out, input.5);
        assert_eq!(out, records::read_nodes(&input));
        assert!(std::sync::Arc::ptr_eq(&input.6.0, &out.0));
        drop(input);
        assert_eq!(out, nodes);
    }
}
RS
check() {
  local name=$1 expected=$2 rc=0
  shift 2
  "$@" > "$name.out" 2> "$name.err" || rc=$?
  echo "$rc" > "$name.status"
  echo "$name ($rc)"
  if [[ $rc != "$expected" ]]; then cat "$name.err" >&2; exit 1; fi
}
check lock 0 cargo generate-lockfile --offline
check check 0 cargo mizar check --locked --offline
check build 0 cargo mizar build --locked --offline
host=$(rustc -vV | sed -n 's/^host: //p')
check rustc 0 rustc --edition=2021 --extern "formal=target/$host/debug/libformal.rlib" probe.rs -o probe
check run 0 ./probe
cp src/records.miz original.miz
trap 'cp original.miz src/records.miz' EXIT
sed 's/I.nodes/I.lost/' original.miz > src/records.miz
check lost 1 cargo mizar check --locked --offline
[[ ! -s lost.out ]]
echo "cargo mizar: formal: records: algorithms.unsupported_source_types" | cmp - lost.err
