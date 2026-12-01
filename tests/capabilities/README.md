# LIB-01 capability probes

Scope: [Issue #3](https://github.com/aabaa/mizar-evo-formal/issues/3), [LIB-01/v1](../../formal/foundation/README.md), under [INIT-02/v1](../../docs/supported-fragments.md). Specification **and upstream tool source**: [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../../docs/upstream-spec.md). Observations below were made on 2026-11-29. The owner checkout was not modified; builds ran in an isolated archive of that commit. Rust: `rustc 1.99.1 (58cf8f9c3 2026-10-13)`; Cargo: `cargo 1.99.1 (5f94df478 2026-08-27)`. The mathematical reference is MizarSystem/MML `047822c4d814630b28eec8ca6b455e9eb912d5ff`; no Mizar-evo MML/core dependency artifact has been selected for acceptance. See the [reuse review](../../formal/foundation/README.md#authority-and-reuse).

## Capability matrix

“Clean syntax” means an AST, zero frontend diagnostics and zero recovered nodes under the stated lexical inputs. It establishes neither resolved imports nor typing. “Corpus passed” means its active expectations were met, including expected failures, at each sidecar's declared stage. No row promotes this to a verified foundation operation or executed Algorithm.

| Surface / route | Syntax evidence | Checking / verification evidence | Runtime evidence / disposition |
| --- | --- | --- | --- |
| New finite collections, tags, tree witnesses, byte/scalar/string/ID and exact integer drafts | **Round 1:** collections, integers, data and examples rejected at this pin; parenthesized ordinary predicates require the pending owner-approved extension. Constructor wrappers remain clean. Counts below. | **Deferred:** no dependency/core closure or general library checker invocation is configured. Imported FOL source itself has syntax diagnostics (L2). All 52 expectations remain open. | **Not executed.** Relational contracts do not imply computable operations. |
| Pure Option/Result Algorithm constructors | [algorithms.miz](../../formal/foundation/algorithms.miz) and [constructors.miz](constructors.miz) clean | **Deferred:** no general checked `set`-result constructor/call chain established. No complete Algorithm acceptance. | **Blocked:** need supported concrete set/pair data and verified executable route (L3/L4). |
| Identity/return; requires/ensures syntax | [identity.miz](identity.miz) and constructor/collection probes clean | Upstream `pass_proof_verification_algorithm_ensures_return_001` active sidecar met its **Open VC-generation** expectation within the 23-case run. This is a bounded `object` identity profile, not acceptance of the new `set` library. | **Blocked:** no authenticated executable/ground invocation/evaluator demonstrated. |
| Mutable state, const, assignment, branch, loop/invariant and assertion | [control.miz](control.miz) clean | Upstream var/const/assert and ghost/snapshot active cases met Open VC expectations. The upstream while-invariant case is **active Open-VC/snapshot evidence**: active tag and runner registration, with three Open goals in the snapshot (ensures, invariant initiation/preservation). Its stale sidecar prose says inactive; that prose is not the runner state. No loop proof or termination credit. | **Not executed.** Control-flow syntax is not an evaluator. |
| Finite collection loop | [collection_loop.miz](collection_loop.miz) clean with explicit lexical summary for `fol_finite` | **Deferred:** no verification of finite enumeration, equality, termination or order independence | **Not executed.** No Pick/set ordering assumption. |
| Source-invalid / historical notation controls | [invalid_return.miz](invalid_return.miz): one `missing_semicolon` diagnostic; [invalid_predicate_call.miz](invalid_predicate_call.miz): two syntax diagnostics and two recovered nodes. [predicate_prefix.miz](predicate_prefix.miz) clean. | The call-style file retains its historical filename: this is an unsupported extension probe at the pin, not an invalid mathematical predicate application. Rejection is syntax-stage only. Invalid return still has an AST and zero recovered nodes; the launcher rejects on diagnostics too. | No runtime submitted. |
| Ghost flow and invalid loop exit | Upstream parser route exercised within its corpus | Upstream active type-elaboration controls `fail_type_elaboration_algorithm_ghost_isolation_001` and `...break_outside_loop_001` met rejection expectations within the 274-case run | No runtime submitted. |
| Bare fail / fail with message | [bare_fail.miz](bare_fail.miz) clean; [message_fail.miz](message_fail.miz) gives five diagnostics and three recovered nodes | **Blocked/ambiguous** for message form: Chapter 2/20 conflict reproduced (L1); no failure-contract proof | No failure or normal-return report produced. |
| Upstream external syntax route | Built `mizar-test`; 173/173 active parser expectations met | Parser alone does not type-check source or establish faithful source-to-AST correspondence | Executed **parser/test software**, not an Algorithm or Tracer. No parser export route selected for #18. |
| Upstream checker/Core/VC route | Corpus sources parsed through the upstream runner | 274/274 type-elaboration and 23/23 proof/VC-stage expectations met. Each run: 0 failures/errors, 23 corpus warnings. Some proof checks are bounded; Open VCs and ATP outcomes are not whole-algorithm proofs. | Executed **checking/test software**, not MVM. |
| MVM and executable artifacts | Source/design inspection only beyond the above probes | Pinned [readiness inventory][readiness] marks verified definition/invocation and executable serializer/loader gates dependency-blocked | **Blocked at this pin:** evaluator/normal-return producer and accepted input chain absent per inventory. No runtime call attempted or normal-return evidence fabricated. |
| Extraction | [§20.10][algorithm] describes a separate route | Pinned [extraction selection design][extraction] requires unresolved producer/mapping/owner inputs before implementation | **Deferred/undemonstrated:** no extraction command/backend was selected or executed. |
| Independent interpreter | No such route implemented by this issue | Requires independent Algorithm semantics/refinement and #10 runtime decision | **Deferred:** no host semantic fallback added. |
| UTF-8 decoding, source identifier recognition and string unescaping | Library carrier definitions only; no decoding/lexing Algorithm drafted | **Deferred to #15** with pinned lexical authority; no normalization or identifier extension invented | Outside the initial hand-authored AST route; not its blocker. |

## Reproduce the checks

Run these from this repository's root, using fresh temporary directories if the named ones exist. `git archive` reads the pin from an available local upstream object database; alternatively fetch that exact commit into a new temporary repository. Nothing writes to the owner's upstream checkout.

```sh
mkdir /tmp/issue-3-upstream-pin
git -C /home/nakasho/mizar-evo archive 22d63fd0673b9b00e589ef4c363f67ca350277ec |
  tar -x -C /tmp/issue-3-upstream-pin
cargo build --offline --locked --manifest-path /tmp/issue-3-upstream-pin/Cargo.toml -p mizar-test
cd /tmp/issue-3-upstream-pin
target/debug/mizar-test parse-only
target/debug/mizar-test type-elaboration
target/debug/mizar-test proof-verification
```

Actual initial build command was `cargo run --offline --locked -p mizar-test -- --help` in that archive: compilation succeeded; `--help` returned usage with exit 2 because that CLI expects a subcommand. The three subsequent corpus commands exited 0 with the matrix counts. The 23 warnings per corpus run are shared metadata warnings (`W-CORPUS-SIZE` and `W-SOUNDNESS-MISSING-CASE`), not suppressed errors. The latter explicitly reports missing upstream soundness-case metadata; these runs do not establish soundness or complete coverage. Inactive cases earn no credit; the while-invariant case is active despite stale sidecar notes. The sidecars and [readiness inventory][readiness] explicitly distinguish Open VC generation from proof/termination/algorithm acceptance.

[parse.rs](parse.rs) is a small syntax-only launcher over upstream public frontend/lexer APIs, not a parser implementation, semantic host, runtime adapter or acceptance framework. It reads unchanged source copies under a `src/` directory because the upstream source loader requires that layout. Its fixture import provider uses the pinned lexer's local-declaration collector to supply direct dependency lexical summaries; these fixtures use public declarations without re-exports or operator declarations. There is no import elaboration, type resolution, AST conversion or proof acceptance. Dependency summaries are lexical inputs even when the dependency source has syntax errors. Consequently a clean result for an importing file **does not** mean its dependency closure was checked. Edition is `2026`; no additional implicit core lexical summary is supplied. Both diagnostics and recovered nodes are inspected, and a missing AST is always unclean.

From this repository's root, prepare exact copies and the external launcher manifest. The Python here writes build configuration only.

```sh
mkdir -p /tmp/issue-3-input/src /tmp/issue-3-probe
cp -R formal tests /tmp/issue-3-input/src/
python3 - <<'PY'
from pathlib import Path
repo = Path.cwd()
upstream = Path('/tmp/issue-3-upstream-pin')
deps = '\n'.join(f'{name} = {{ path = "{upstream}/crates/{name}" }}'
                 for name in ('mizar-frontend', 'mizar-session', 'mizar-lexer'))
Path('/tmp/issue-3-probe/Cargo.toml').write_text(f'''[package]
name = "lib01-syntax-probe"
version = "0.0.0"
edition = "2024"
[[bin]]
name = "lib01-syntax-probe"
path = "{repo}/tests/capabilities/parse.rs"
[dependencies]
{deps}
''')
PY
cp /tmp/issue-3-upstream-pin/Cargo.lock /tmp/issue-3-probe/Cargo.lock
CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --manifest-path /tmp/issue-3-probe/Cargo.toml
```

Seeding from the pinned lock avoids floating registry versions; the resulting lock adds only `lib01-syntax-probe 0.0.0`, with every dependency name/version/source present in the upstream lock. The first exploratory launcher build had selected newer cached transitive versions before the pinned lock was copied; **the final observations were rerun with the seeded lock**. Subsequent builds can use `--offline --locked`. If an offline dependency is unavailable elsewhere, record that build blocker instead of claiming a check. No repository Cargo workspace or CI was added.

```sh
/tmp/issue-3-upstream-pin/target/debug/lib01-syntax-probe /tmp/issue-3-input \
  observe formal/foundation/collections.miz \
  observe formal/foundation/integers.miz \
  observe formal/foundation/data.miz \
  clean formal/foundation/algorithms.miz \
  observe formal/foundation/examples.miz \
  clean tests/capabilities/identity.miz \
  clean tests/capabilities/control.miz \
  clean tests/capabilities/constructors.miz \
  clean tests/capabilities/collection_loop.miz \
  reject tests/capabilities/invalid_return.miz \
  clean tests/capabilities/bare_fail.miz \
  observe tests/capabilities/message_fail.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz
/tmp/issue-3-upstream-pin/target/debug/lib01-syntax-probe /tmp/issue-3-input \
  observe formal/fol/syntax.miz
```

Round-1 commands used unchanged byte copies in `/tmp/issue-3-fix1-input/src/` (substitute that root for `/tmp/issue-3-input` above), with the existing pinned launcher and seeded lock. Both commands exited 0. `observe` has **no acceptance oracle**: successful launcher exit is not source acceptance.

| Exact revised source | AST | Diagnostics | Recovered nodes | Status at unchanged pin |
| --- | --- | --- | --- | --- |
| `formal/foundation/collections.miz` | present | 24 | 24 | Rejected; pending predicate notation |
| `formal/foundation/integers.miz` | present | 22 | 22 | Rejected; pending predicate notation |
| `formal/foundation/data.miz` | present | 24 | 23 | Rejected; pending predicate notation and recovery cascade |
| `formal/foundation/algorithms.miz` | present | 0 | 0 | Clean syntax, imports unchecked |
| `formal/foundation/examples.miz` | present | 81 | 105 | Rejected; pending predicate notation and recovery cascade |
| Unchanged `formal/fol/syntax.miz` | present | 38 | 36 | Rejected; preserved #4 draft |

Diagnostics in the four rejected foundation files are `malformed_formula_expression`, `malformed_term_expression` and cascading `missing_semicolon` (one in data and one in examples; the unchanged FOL source has two more). They occur at predicate applications/formula recovery boundaries. No lexical diagnostic was observed for these files. To separate this from other drafting errors, a **temporary diagnostic variant** of each file, changing only predicate *applications* to the old prefix term-list form, was also probed in `/tmp/issue-3-fix1-prefix/src/`; all five and the analogous FOL variant were clean (0 diagnostics/0 recovered). The conditional zero/negative functor definition is clean on that variant. This is localization evidence only, not a verification of the extension grammar, not acceptance of the authored sources and not a proposal to rewrite #4. Neither the variants nor a new parser were committed. Mechanical acceptance of the revised source remains blocked/unverified pending upstream grammar and core inputs; other semantic/type/definition errors may remain hidden behind parser recovery.

The unchanged controls were rerun: identity/control/constructors/collection-loop/bare-fail and prefix predicate control are clean; invalid return rejects with 1 diagnostic/0 recovered; historical call-style rejects with 2/2; message-fail rejects with 5/3. Together with `algorithms.miz`, this is **7 clean syntax observations**, not the earlier 11.

**Historical evidence (pre-revision head `e8636a0e2aed2a3a34d2f1b75e72dec9673c1de2`):** the original prefix-style foundation inputs gave 11 clean observations in the combined launcher run; invalid return and multiargument call-style controls rejected; message-fail gave 5/3. The unchanged FOL file gave 38/36. Those are actual observations for those old bytes, not results for the revised sources. [predicate_prefix.miz](predicate_prefix.miz) and [invalid_predicate_call.miz](invalid_predicate_call.miz) are retained unchanged. The owner approved the direction in [PRED-ARG-PARENS][parens] at separate reference `642ff5d2add8a16ebf8bde117704cbfdfef5ee1d`; its status is planned, with grammar/compatibility review pending. No extension implementation or repin is claimed.

The round-1 rerun of `target/debug/mizar-test parse-only`, `type-elaboration` and `proof-verification` again exited 0: 173/173, 274/274 and 23/23 active corpus expectations met, each with 0 failures/errors and 23 metadata warnings. The active while-invariant snapshot has three **Open** VCs; neither these runs nor the syntax variants establish loop verification, termination, Algorithm execution or a foundation proof. Exact-copy and pinned-source checks are recorded in [self-review](../../formal/foundation/review.md).

Additional inspection: `command -v mizar-evo mizar mizar-checker cargo` found only Cargo on PATH. `cargo metadata --offline --locked --no-deps --format-version 1` in the archive listed binary targets `mizar-test` and the LSP `mizar`. Neither result alone proves runtime absence; runtime findings rest on the pinned readiness and extraction contracts, not a guessed command name.

## Owner handoff

Recipient: **aabaa, upstream language/processor owner**, through existing PR #30's revision/re-review handoff. No upstream changes or new upstream issue were made. These findings extend [#2's O1/O2](../../docs/parser-boundary.md#owner-handoff); they are not a second task queue.

| Finding | Minimal reproducer, authority, actual result | Owner disposition needed |
| --- | --- | --- |
| **L1 — message-bearing fail (O1 reproduced)** | `definition algorithm f() do fail "message"; end; end;` in [message_fail.miz](message_fail.miz). [§20.2.6/A.20][algorithm] permits it; [§2.7/A.2][lexical] restricts string recognition. At the pin: lexer candidate rejection at both quotes, malformed fail term and two error-token diagnostics; five total, three recovered nodes. Bare fail control is clean. | Resolve the specification conflict and lexer/parser route. Expected failures can use typed Result values; do not invent quote semantics or treat this as a valid executed failure. |
| **L2 — approved predicate direction, pending upstream** | Historical [prefix](predicate_prefix.miz) control is clean; [call-style](invalid_predicate_call.miz) is rejected (2/2). Pinned [A.9][grammar] has a predicate head and term list without ordinary multiargument call-style lists. Revised foundation counts and unchanged FOL 38/36 are above. | Owner-approved [PRED-ARG-PARENS][parens] permits optional parentheses as a direction, with grammar/compatibility review pending. Preserve #4 and use parenthesized foundation applications; revised files are blocked/unverified at the pin. Submit this bounded draft revision now; do not require the extension to finish it. No local extension or silent repin. |
| **L3 — foundation checking and executable route (extends O2)** | Small [constructor wrapper](constructors.miz) `return lib_some(x);` plus the pair definition in `collections.miz`; [§10.3/13.4][terms] and [§20.1/20.9][algorithm] are the authorities. Syntax is clean; no general checked core/set constructor chain or executable export/evaluation was submitted. Bounded `object` identity VC generation was actually reproduced, with Open goals. | Identify pinned core axioms/library artifacts and general checker invocation; resolve the pending syntax/core dependencies; then supply authentic verified body, concrete typed invocation, executable artifact/loader and MVM normal return, or demonstrate extraction through its own contracts. Missing producers are blockers, not permission to synthesize proof/runtime evidence. |
| **L4 — executable collection/integer functions to bind** | The extensional contracts `lib_at`, `lib_lookup`, `lib_put`, `lib_enumerates`, `lib_int_add`/`lib_int_mul`/`lib_divmod` and the [collection loop](collection_loop.miz) need decidable data equality, finite enumeration, storage/allocation and exact integer operations. Library relations are drafted; no pinned executable library providing these functions has been identified. | The [MML reuse review](../../formal/foundation/README.md#authority-and-reuse) now pins the intended natural/integer, pair, XFinSequence and map concepts. Owner to identify compatible Mizar-evo artifact bindings and demonstrated executable functions; keep the provisional contracts/refinement obligations explicit meanwhile. No MML import names, built-in byte/string/datatype/map syntax, Pick computability or host semantic implementations are assumed. UTF-8/lexing-only functions stay deferred to #15. |

[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[terms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/13.term_expression.md
[readiness]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-vc/en/mvm_readiness.md
[extraction]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/design/mizar-doc/en/extract_select.md

[parens]: https://github.com/aabaa/mizar-evo/blob/642ff5d2add8a16ebf8bde117704cbfdfef5ee1d/doc/design/task_contracts/en/PRED-ARG-PARENS.md

Issue #24 adds [quantified_contract.miz](quantified_contract.miz), a minimal
quantified `ensures` header permitted by pinned Chapter 20.1/20.4. The unchanged
pinned frontend reports lexical `ScopeSkeleton(MissingEnd)` (one diagnostic,
zero recovered nodes), independently of predicate-call parentheses. This is
an upstream capability reproducer, not intentionally invalid syntax or a
checked proof. See [ASSURE-02's review](../../tracer/refinement-review.md).
