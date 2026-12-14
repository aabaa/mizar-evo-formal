# How far does the FOL syntax draft get?

**[Issue #60 · I60-SEMCHECK][handoff] · 2026-12-14 · preparation only**

**The unchanged file parses and reaches local declaration and signature
collection. Type checking remains blocked.** The upstream type-elaboration
runner could not extract the input it needs from the parsed file. The first
definition alone reproduces the gap. Whether the full draft is well typed
remains unknown.

## What was tested

- [`formal/fol/syntax.miz`][file] at Formal
  `cfb23d04134d42af10eafdcb9be5d31a91477a16`, SHA-256
  `c49710e0fe885bcd6123e9c7f2ec7a865525d444f4f77f62c629a4da2b5f4aae`.
  Its 367 lines (10,160 bytes) are a size measurement. This
  [FOL-01/v1](../formal/fol/README.md) draft defines the set coding,
  `FolSignature` and scoped well-formedness used by later work. It exercises
  ordinary predicate calls without any imports, isolating local checking.
- **S** is the [owner-designated frozen migration target][owner],
  `aabaa/mizar-evo@092f6fc3c688420c1fa8e80d789cb806d91ab37f`.
  Both the English specification and the processor sources for this
  observation come from S. The [migration authority table](migration-assurance.md#authority-and-evidence)
  distinguishes the reviewed plan D and the #32/#33 work. The
  [prelude follow-up][prelude] and later processor revisions are outside this run.
- **O** remains the [Formal pin](upstream-spec.md) for INIT-02/v1,
  `22d63fd0673b9b00e589ef4c363f67ca350277ec`. The [historical run][old]
  records an AST with **38 diagnostics and 36 recovered nodes** on this
  file. I reused that rejection without rerunning O. The source, launcher
  and three controls are unchanged from the #56 baseline and the original
  #60 inventory. Membership in the audit's ten files is unverified.

## Observations on S

| Stage | Observed result | Limit |
| --- | --- | --- |
| Syntax, [existing launcher][probe] | Exit 0, `ast=true diagnostics=0 recovered=0 syntax=clean` | Edition 2026, no imports or extra core summary. No independent source-to-AST correspondence check |
| `mizar-test declaration-symbol` | Exit 0, 1 case, 1 passed, 0 errors. A separate partial-payload control exposed symbol kinds for `fol_zero` (functor), `FolSignature` (structure) and `fol_sentence` (predicate) | [Declaration shells and signature projection][collect]. The normal pass requires no detail keys and leaves [payload equality unchecked][decl]. No assurance of complete binding or checked bodies |
| `mizar-test type-elaboration` | Exit 1, 1 case, 0 passed, 1 failed, 1 error. `E-TYPE-ELABORATION-ASSERT` reported `expected detail keys [] but got ["type_elaboration.external_dependency.ast_payload_extraction"]` | The runner reached the extraction boundary. This gives no type judgment on the source |
| Separate `mizar build` check profile | Exit 3, `mizar: filesystem build bootstrap is unavailable` | [The CLI returns this after parsing the arguments][cli], before reading the workspace. No package check |
| Definition admission, obligations and proofs | Unreached. The file contains definitions, with no theorem proof to run | Only processor tools executed. No Algorithm, Tracer, Translation Checker or ATP run. No proof, release or coverage credit |

The corpus runner [reopens the bytes in its own edition-2026 package][input]
(`mizar-test-corpus`, module `tests.miz.pass.fol.fol_001`) for each stage.
The syntax launcher uses `lib01-probes`, module `formal.fol.syntax`.
These are separate observations on identical bytes. No AST was passed
from one test to another.

### First blocker and controls

[Lines 8–10][zero] suffice to reproduce the type-runner failure.

```mizar
definition
  func FolZeroDef: fol_zero -> set equals {};
end;
```

The [runner][dispatch] tries specific source forms. Its [functor route][functor]
includes a guarded case and an [exact fixture profile][profile]. The
[reported key][key] comes from the [fallback][fallback] when the
[`reserve` extractor][reserve] fails, before it can build that checker input.
Its [allowed nodes][nodes] exclude functor definitions, and neither input
contains a `reserve` item. The key alone identifies no missing external
package. This localizes a limitation of this route. It does not establish
which item would first fail under a general checker.

| Input | Syntax | Declaration | Type runner |
| --- | --- | --- | --- |
| `zero`, the block above | Clean | Exit 0 | Exit 1, same extraction key as the full file |
| `twice`, two copies in the same module | Clean | Exit 1, `E-DECLARATION-SYMBOL-ASSERT` with `declaration_symbol.signature.same_signature_definition_conflict` | Exit 1, `type_elaboration.lower_stage.declaration_symbol.signature.same_signature_definition_conflict` |
| `cycle`, replace `{}` with `fol_zero` | Clean | Exit 0 | Exit 1, same extraction key as `zero` |

[S §§10.1, 10.3][definitions] require a well-formed admitted right side
including the result guard. [§13.4.1][sets] gives the enumeration form.
The circular variant violates the non-recursion rule in both
[O §10.3.3][oldfunc] and S. The declaration pass cannot distinguish it
from `zero`. The duplicate demonstrates a distinct earlier conflict.
Neither failure establishes correctness of the other cases.

For the syntax controls, the historical `invalid_predicate_call.miz` and
`predicate_prefix.miz` both gave an AST and 0/0 on S. Compare
[O A.9][oldpred] with S's [declaration patterns][patterns] and
[application rule][calls], including precedence of complete interpretations.
[`invalid_return.miz`][invalid] gave an AST, one `missing_semicolon`
diagnostic at bytes 180..183 and **zero** recovered nodes, hence rejection
([S §20.2.6][return]). The launcher's exit 0 includes that expected rejection.

## Reproduce the observations

Run from the Formal baseline in Bash with a fresh scratch directory, cached
Cargo dependencies and an existing clean source tree at S. Here `U` was
`$HOME/orchestration/studies/2026-12-12-mizar-phase4-19b-1/worktree`, used
read-only. Substitute its location. No shared target directory, standing
MF3 assets or prior temporary scripts are needed. The following uses
`B` for the local debug directory. Keep nonzero statuses visible and
continue after the expected failures.

```bash
S=092f6fc3c688420c1fa8e80d789cb806d91ab37f
U="$HOME/orchestration/studies/2026-12-12-mizar-phase4-19b-1/worktree"
F=cfb23d04134d42af10eafdcb9be5d31a91477a16
git rev-parse HEAD
git diff --exit-code f1d311b03fbdb05f5bc97fa0d4a67ea8f6d4b7e9 "$F" -- formal/fol/syntax.miz tests/capabilities/{parse.rs,invalid_return.miz,invalid_predicate_call.miz,predicate_prefix.miz}
git diff --exit-code 17616255f9ab56e7e230ecc6f3c26bc1ef07a215 "$F" -- formal/fol/syntax.miz tests/capabilities/{parse.rs,invalid_return.miz,invalid_predicate_call.miz,predicate_prefix.miz}
git -C "$U" rev-parse HEAD 'HEAD^{tree}' HEAD:doc/spec/en
git -C "$U" --no-optional-locks status --porcelain --untracked-files=all -- Cargo.toml Cargo.lock crates doc/spec/en .cargo
git -C "$U" diff --exit-code "$S" 7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f -- Cargo.toml Cargo.lock crates doc/spec/en
rustc --version
cargo --version
wc -lc formal/fol/syntax.miz
sha256sum formal/fol/syntax.miz tests/capabilities/parse.rs "$U/Cargo.lock"
```

Observed S root tree `db5587d7ffb1986675df8f7ee379914a7ebf4176`,
English tree `e3c6548c41f5c1d1d75107838e0896ac56f6c60e`, clean listed
paths before and after. All three diffs exited 0.
Rust 1.99.1 (`58cf8f9c3`), Cargo 1.99.1 (`5f94df478`), x86_64 Linux.
The launcher SHA-256 was
`51b23a6d7a04d00cfc33c6797aeec1ee2246c14a10a7f133d754cc30e7800d91`.
The S lock and seeded probe lock after building were respectively
`eeb83a3365d451325c125d63235585d026f5fe00b3d2892cd978514e4bfffd4a` and
`0e71ac8bd6796f2444061e0740860079d883199b84e999400f83ab6a2ef314cb`.

```bash
D=$(mktemp -d /tmp/i60-semcheck.XXXXXXXX)
export CARGO_TARGET_DIR="$D/target" CARGO_BUILD_JOBS=1 CARGO_PROFILE_DEV_DEBUG=0
B="$CARGO_TARGET_DIR/debug"
mkdir -p "$D/input/src/formal/fol" "$D/input/src/tests/capabilities" "$D/parse"
cp formal/fol/syntax.miz "$D/input/src/formal/fol/"
cp tests/capabilities/{invalid_return,invalid_predicate_call,predicate_prefix}.miz "$D/input/src/tests/capabilities/"
(cd "$D/input/src" && sha256sum formal/fol/syntax.miz tests/capabilities/*.miz)
cat > "$D/parse/Cargo.toml" <<EOF
[package]
name = "lib01-syntax-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "lib01-syntax-probe"
path = "$PWD/tests/capabilities/parse.rs"
[dependencies]
mizar-frontend = { path = "$U/crates/mizar-frontend" }
mizar-session = { path = "$U/crates/mizar-session" }
mizar-lexer = { path = "$U/crates/mizar-lexer" }
EOF
cp "$U/Cargo.lock" "$D/parse/Cargo.lock"
cargo build --offline --manifest-path "$D/parse/Cargo.toml"
cargo build --offline --locked --manifest-path "$D/parse/Cargo.toml"
cargo build --offline --locked --manifest-path "$U/Cargo.toml" -p mizar-lsp --bin mizar -p mizar-test --bin mizar-test
sha256sum "$D/parse/Cargo.lock"
sed -n '8,10p' formal/fol/syntax.miz > "$D/input/src/zero.miz"
cat "$D/input/src/zero.miz" "$D/input/src/zero.miz" > "$D/input/src/twice.miz"
sed 's/equals {}/equals fol_zero/' "$D/input/src/zero.miz" > "$D/input/src/cycle.miz"
"$B/lib01-syntax-probe" "$D/input" clean formal/fol/syntax.miz \
  clean tests/capabilities/invalid_predicate_call.miz clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_return.miz clean zero.miz observe twice.miz observe cycle.miz
"$B/mizar" build --workspace "$D/input" --profile check --target formal.fol.syntax
echo "cli=$?"
```

All three builds exited 0 (Cargo reported 18.86 s, 0.01 s and 1 min 54 s).
The copies matched. `observe` only prints results. The two corpus stages
below each run **one** case per invocation. Their temporary `pass` sidecars
ask whether the runner returns no detail keys, including for the controls.
They specify no acceptance oracle or coverage claim for the mathematics.

```bash
for stage in declaration_symbol type_elaboration; do
  phase=resolve
  if [ "$stage" = type_elaboration ]; then phase=type_check; fi
  W="$D/$stage"
  P="$W/tests/miz/pass/fol"
  mkdir -p "$P" "$W/tests/coverage"
  cp "$U/doc/spec/en/10.functors.md" "$W/"
  cp formal/fol/syntax.miz "$P/fol_001.miz"
  cmp formal/fol/syntax.miz "$P/fol_001.miz" || exit 1
  cat > "$W/tests/coverage/spec_trace.toml" <<EOF
[[requirement]]
id = "i60.functors"
source = "10.functors.md"
section = "10.1 Overview and Syntax"
stage = "$stage"
status = "planned"
required = false
coverage = "pass_and_fail"
tests = []
EOF
  cat > "$P/fol_001.expect.toml" <<EOF
schema_version = 1
id = "fol_001"
kind = "pass"
stage = "$stage"
domain = "functors.definition"
source = "fol_001.miz"
expected_outcome = "pass"
expected_phase = "$phase"
tags = ["active_$stage"]
diagnostic_codes = []
spec_refs = ["i60.functors"]
EOF
done
"$B/mizar-test" declaration-symbol --workspace-root "$D/declaration_symbol"
echo "declaration=$?"
"$B/mizar-test" type-elaboration --workspace-root "$D/type_elaboration"
echo "type=$?"
for item in zero twice cycle; do
  for stage in declaration_symbol type_elaboration; do
    W="$D/$item/$stage"
    mkdir -p "$W"
    cp -R "$D/$stage/." "$W/"
    cp "$D/input/src/$item.miz" "$W/tests/miz/pass/fol/fol_001.miz"
    cmp "$D/input/src/$item.miz" "$W/tests/miz/pass/fol/fol_001.miz" || exit 1
  done
  "$B/mizar-test" declaration-symbol --workspace-root "$D/$item/declaration_symbol"
  echo "$item declaration=$?"
  "$B/mizar-test" type-elaboration --workspace-root "$D/$item/type_elaboration"
  echo "$item type=$?"
done

cp -R "$D/declaration_symbol" "$D/payload"
echo 'declaration_symbol_payloads = ["declaration_symbol.symbol.kind.fol_zero.functor"]' >> "$D/payload/tests/miz/pass/fol/fol_001.expect.toml"
"$B/mizar-test" declaration-symbol --workspace-root "$D/payload" 2>"$D/payload.err"
echo "payload=$?"
sed -n 's/.* but got \[\(.*\)\]$/\1/p' "$D/payload.err" |
  grep -o 'declaration_symbol\.symbol\.kind\.[^"]*' |
  grep -E '\.(fol_zero|FolSignature|fol_sentence)[.%]'
```

Each corpus exit 0 was one pass. Each exit 1 was one failed case and one
error. Each had nine metadata warnings (seven optional roots, planned
manifest entry and naming), plus a size warning for the full type run.
The last command group intentionally requests only one payload key.
The separate exit 1 (`E-DECLARATION-SYMBOL-ASSERT`, actual detail keys
`[]`) exposes the longer actual list. The filter selects the three
symbol kinds above from that list.

## Next implementation and independent reproduction

- **Upstream processor.** The [reviewed delivery plan][plan] places local
  binding in S-LOCAL, definition admission in M-DEF with the relevant Base
  inputs, and package/CLI integration in S-PKG/S-CLI. The next useful
  check would carry `FolZeroDef` through resolution and the result guard
  in Checker, distinguish `cycle`, then retry the whole module. The
  `mizar-test` adapter could expose that result. No definitions, pins,
  host semantics or implementation changed.
- **[Issue #63][repro].** Retain the two exact source revisions, lock and
  launcher identities, byte comparisons, manifests, invocations and full
  stdout, stderr and statuses from a separate environment. Shared inputs
  are the sources, build recipe and processor. Independently derive
  expected checks and additional counterexamples from the cited clauses,
  including a syntax-clean invalid body. Require the intended failure
  stage and actual case count. The extraction gap cannot count as detecting
  circularity. Preserve O's evidence separately. Independent reproduction,
  signed receipts and all downstream obligations remain unverified here.

[handoff]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7697378684
[owner]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7648891359
[prelude]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7693218320
[file]: https://github.com/aabaa/mizar-evo-formal/blob/cfb23d04134d42af10eafdcb9be5d31a91477a16/formal/fol/syntax.miz
[zero]: https://github.com/aabaa/mizar-evo-formal/blob/cfb23d04134d42af10eafdcb9be5d31a91477a16/formal/fol/syntax.miz#L8-L10
[old]: ../tracer/proof-continuation-review.md#actual-checks
[probe]: ../tests/capabilities/parse.rs#L96-L142
[collect]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/shared.rs#L208-L230
[decl]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/declaration_symbol.rs#L159-L190
[cli]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-lsp/src/main.rs#L24-L39
[input]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/shared.rs#L232-L270
[dispatch]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L4821-L4871
[functor]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_functor_definition.rs#L866-L924
[profile]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_functor_definition.rs#L976-L994
[key]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L1040-L1041
[fallback]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner.rs#L5779-L5792
[reserve]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_reserve.rs#L454-L473
[nodes]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/crates/mizar-test/src/runner/type_elaboration/source_reserve.rs#L1367-L1402
[definitions]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/10.functors.md#L37-L97
[sets]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/13.term_expression.md#L118-L124
[oldfunc]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md#L209-L218
[oldpred]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md#L354-L363
[patterns]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/09.predicates.md#L180-L195
[calls]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/14.formulas.md#L53-L59
[invalid]: ../tests/capabilities/invalid_return.miz
[return]: https://github.com/aabaa/mizar-evo/blob/092f6fc3c688420c1fa8e80d789cb806d91ab37f/doc/spec/en/20.algorithm_and_verification.md#L468-L477
[plan]: https://github.com/aabaa/mizar-evo/blob/7f5d58ad9d4c2bd4267d9b0b5d1a9e790ea7d37f/doc/design/todo.md#L155-L180
[repro]: https://github.com/aabaa/mizar-evo-formal/issues/63
