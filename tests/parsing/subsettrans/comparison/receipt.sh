#!/usr/bin/env bash
# #60. Rebuild #88's own production API, outside either checkout.
set -euo pipefail
P=tests/parsing/subsettrans
W=$(mktemp -d)
echo "$W"
export CAPTURES="$W/wire" CARGO_TARGET_DIR="$W/target" CARGO_BUILD_JOBS=2
export CARGO_PROFILE_DEV_DEBUG=0 CARGO_INCREMENTAL=0 CARGO_PROFILE_TEST_DEBUG=0
mkdir -p "$W"/{strict,wire,crates/check/tests,tests/fixtures}
git -C "$UPSTREAM" archive 9a1ca42bbf29c1658fd166f067527a658d2b3b9e | tar -xC "$W/strict"
tool=.tools/provers/vampire-4.9
mkdir -p "$W/strict/$tool"
cp "$UPSTREAM/$tool/vampire" "$W/strict/$tool/"
cp -r "$W"/strict/tests/fixtures/{x-base2026,m-alias} "$W/tests/fixtures/"
gzip -dc "$P/receipt.json.gz" > "$CAPTURES/foreign"
cat "$W/strict/crates/mizar-test/tests/module_imports.rs" "$P/comparison/receipt.rs" > "$W/crates/check/tests/replay.rs"
cp "$W/strict/Cargo.lock" "$W/crates/check/"
(
  cd "$W/crates/check"
  {
    echo '[package]
name="formal-replay"
version="0.0.0"
edition="2024"
[dev-dependencies]
serde_json="1"'
    for dep in artifact atp build checker core driver kernel proof resolve session syntax vc; do
      echo "mizar-$dep={path=\"../../strict/crates/mizar-$dep\"}"
    done
  } > Cargo.toml
  cargo build --tests --offline
  cargo test --locked --offline --test replay formal_inventory -- --exact --nocapture
)
# Test the two syntax views of the very same request. Workspace IDs and
# the client lexical key change on every run. Only check key consistency
# here. The historical observation retains its independent fixed key.
PYTHONPATH="$P" python3 - <<'PY'
import os
from pathlib import Path
from test_observation import SubsetTrans, strict_json

wire = Path(os.environ["CAPTURES"])
capture = strict_json((wire / "export").read_bytes())
test = SubsetTrans()
test.syntax = capture["syntax"]
test.test_both_units()
test.test_whole_fixture_coordinates()
test.test_group_fixture_coordinates()
test.test_head_fixture_coordinates()
keys = strict_json(bytes(test.syntax["theorem"]["cache_keys"]))
test.assertIs(type(keys[3][1]), int)
contract = strict_json(bytes(capture["production"]["definition"]["contract"]))
test.check_environment(contract["summary"], base="path+file://" + (wire / "workspace").read_text() + "/",
                       client_key=keys[3][1])
print("matched both syntax views, coordinates and lexical provider")
PY
