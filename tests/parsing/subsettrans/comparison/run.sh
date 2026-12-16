#!/usr/bin/env bash
# #60 only. Run from the Formal root with UPSTREAM pointing at mizar-evo.
# Reuse the comparison processor's Boolean test loader, checker and runtime.
set -euo pipefail
V=f4c1cf0f24d0add3400f7573e31a7bb6ea044f10
W=$(mktemp -d)
echo "$W"
mkdir -p "$W"/{processor,crates/probe/src,tmp,tests/fixtures}
git -C "$UPSTREAM" archive "$V" | tar -xC "$W/processor"
cp -R "$W/processor/tests/fixtures/x-base2026" "$W/tests/fixtures/"
cp tests/parsing/subsettrans/comparison/singleton.miz "$W/"
cp "$W/singleton.miz" "$W/import.miz"
# Exercise the return import separately. The literal goal tests no sequence law.
echo 'theorem Observe: true = true by computation(read_after_append(false), evidence: true);' >> "$W/import.miz"
cd "$W/crates/probe"
export TMPDIR="$W/tmp" CARGO_TARGET_DIR="$W/target"
export CARGO_BUILD_JOBS=2 CARGO_INCREMENTAL=0 CARGO_PROFILE_TEST_DEBUG=0
cp "$W/processor/Cargo.lock" .
cat > Cargo.toml <<'TOML'
[package]
name = "singleton-test"
version = "0.0.0"
edition = "2024"
[dev-dependencies]
serde_json = "1"
TOML
for dep in artifact build checker core driver frontend kernel lexer proof resolve session vc; do
  echo "mizar-$dep = { path = \"../../processor/crates/mizar-$dep\" }" >> Cargo.toml
done
cat > src/lib.rs <<'RS'
include!("../../../processor/crates/mizar-test/tests/boolean_validation.rs");

#[test]
fn singleton() {
    use mizar_build::cancel::CancellationSignal;
    use mizar_driver::runtime::BooleanRuntime;
    use mizar_proof::policy::VerifierPolicy;
    use mizar_resolve::resolved_ast::{TgDeclarationIdentity, builtin_tg_interface};
    use mizar_vc::generator::{check_source_boolean_algorithm, check_source_boolean_foundation};
    use mizar_vc::vc_ir::VcKind;
    let (base, typed, env) = inputs("tests/fixtures/x-base2026/foundation/src/boolean.miz",
        "base", "boolean", None).unwrap();
    let (_, digest) = builtin_tg_interface().unwrap();
    let member = TgDeclarationIdentity::from_builtin("2026", digest, "core", "in").unwrap();
    let foundation = check_source_boolean_foundation(&base, &typed, &env, base.module(), member).unwrap();
    let snapshot = BuildSnapshotId::from_published_schema_str(&format!(
        "mizar-session-build-snapshot-v1:{}", "ab".repeat(32))).unwrap();
    let text = std::fs::read_to_string(root().join("singleton.miz")).unwrap();
    let mutants = [
        ("return present;", "return raw;", "boolean.e2_postcondition"),
        ("if i = last", "if i = row.length", "boolean.e2_postcondition"),
        ("row.entry := false;", "row.entry := true;", "boolean.e4_failure"),
        ("var raw := false;", "var raw := true;", "boolean.e4_failure"),
        ("row.length := true;", "row.length := false;", "boolean.e4_failure"),
        ("last := row.length;", "last := true;", "boolean.e4_failure"),
    ];
    let mut cases = vec![("singleton.miz".to_owned(), None), ("import.miz".to_owned(), None)];
    for (i, (old, new, reason)) in mutants.into_iter().enumerate() {
        assert_eq!(text.matches(old).count(), 1);
        let path = format!("mutant{i}.miz");
        std::fs::write(root().join(&path), text.replace(old, new)).unwrap();
        cases.push((path, Some(reason)));
    }
    for (path, reason) in &cases {
        let (source, typed, env) = inputs(path, "bool-client", "singleton", None).unwrap();
        let check = mizar_checker::type_checker::check_source_boolean_algorithm_types(
            &source, &typed, &env, foundation.symbols(), foundation.mode()).unwrap();
        let core = mizar_core::elaborator::lower_source_algorithms(&check).unwrap();
        let cfg = mizar_core::control_flow::build_control_flow_ir(&core);
        let outcome = check_source_boolean_algorithm(&source, &typed, &env, &foundation, &core, &cfg, snapshot);
        if let Some(reason) = reason {
            let error = outcome.err().expect("mutant accepted");
            println!("{path} {error}");
            assert_eq!(error, *reason);
            continue;
        }
        let checked = outcome.unwrap();
        assert!(checked.assumptions().is_empty());
        let vcs = checked.vcs().vcs();
        for kind in [VcKind::AlgorithmPostcondition, VcKind::AlgorithmE4NormalReturn] {
            assert_eq!(vcs.iter().filter(|vc| vc.kind == kind).count(), 1);
        }
        println!("{path} checked {:?}", checked.results());
        assert_eq!(checked.results(), [Some(1), Some(0)]);
        let policy = VerifierPolicy::development();
        let cancel = CancellationSignal::default();
        let runtime = BooleanRuntime::stage(&checked, &policy, &root(), &cancel).unwrap();
        if path == "import.miz" {
            let call = &checked.boolean_theorems()[0].calls[0];
            let result = runtime.run(&checked, &policy, call.input, None, None, &cancel).unwrap();
            let record = checked.derivation(call, result).unwrap();
            let error = checked.import_boolean_clause(0, 0, &record).unwrap_err();
            println!("{path} {error}");
            assert_eq!(error, "e5.profile");
            continue;
        }
        for (index, expected) in [(false, true), (true, false)] {
            let actual = runtime.run(&checked, &policy, index, None, None, &cancel).unwrap();
            println!("index {index}, present {actual}");
            assert_eq!(actual, expected);
        }
    }
}
RS
cargo test --offline --lib --no-run
cargo test --offline --locked --lib -- --exact singleton --nocapture | tee "$W/result"
grep -Fq 'test result: ok. 1 passed' "$W/result"
