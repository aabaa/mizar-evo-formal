# Issue #22 self-review and independent audit handoff

Implementer self-review, 2026-11-30, **TR-06/v1**, branch
`issue-22-tracer-algorithm-obligations`. Base:
`5c7184265378b42d3a84f02cb5bdff2f66a9309d`, equal to origin/main and remote
main at inspection, including merged #13/#17/#19/#21. The topic remote was
absent. This is an implementation handoff, **not** an independent audit,
mechanical acceptance, completed acceptance criteria or issue closure.
The user authorized work and push, explicitly excluding PR creation, owner
comments and merging. No delegated agents, upstream modifications, PRs,
comments, merges or issue-state changes were used.

## Protocol and independent review

First attempted `gh issue view 22 --repo aabaa/mizar-evo-formal`; the sandbox
could not connect. Connected GitHub `fetch_issue` read #22 in full, including
its PR #35/#49 extensions, then complete dependency bodies #17/#21 and the
existing #19 comparison interface issue. All three dependencies were closed
as completed. Read AGENTS.md, README.md, docs/architecture.md,
docs/roadmap.md, CONTRIBUTING.md, the pinned specification/fragment/parser
boundaries, #17 reference generation, #19 comparison/admission/closure,
#21 calculus/flow/operational semantics, all 37 fixtures and the A37 repair.
No additional repository self-review checklist was found. The governing
protocol requires independent-spec review, small scoped changes, exact
revisions/commands, negatives and separate assurance dimensions.

The specification/parser pin stays
**22d63fd0673b9b00e589ef4c363f67ca350277ec**. Read the retained pinned
Chapter 20 state, assignment, conditional/loop/return/fail/Pick/contracts,
termination/reflection and §20.13 rules; cross-checked Algorithm authoring
with §§20.1.3/20.2.1 and Appendix A. The temporary archive's relevant
specification/toolchain blobs were hashed against the pin. Production Rust
semantics/VCs/verdicts were not used as an oracle or expected output.

| Scope / criterion | Self-review finding |
| --- | --- |
| Independent implementation | `algorithm_data.miz`, `algorithm_vcs.miz`, `algorithms.miz` draft initialized resolved scalar-block traversal, capture-safe old-state WP, complete root/loop emission and package construction. Reference generation has no P input. Independent `alg_command/body/mode/vc_step/reference_vcs` gates remain explicit. |
| State/path/CFG | Every tree occurrence has a command/continuation node with exact G, N/Bk/Ct, WP, child edge IDs, incoming structural route, loop stack and derivation index. Branch guards are composed in formulas; routes are not stale assumed mutable facts. This is a backward continuation graph, not a full source CFG builder. |
| Source binding | Entire source/block/expression/static/initialization/contract/context/identity/direct-requirement association is independently authenticated external input. Occurrences/spans/translation bindings remain alongside the block. No S0/parser/host semantics, receipt producer or source lowering was added. |
| Loop/child coverage | Every root and loop exit/body/Nat record survives, including both equal-formula branch loops and dead/nested annotations. All children get derivation/node records. Formula sets may collapse equal formulas but occurrence and selected-premise-slot graphs cannot. |
| Freshness / exits | One threaded global pool initially reserves variables/result/all Pick binders. Successor and head IDs are fresh, immutable where needed and never reused; lexical G and loop stacks retain then pop nested heads. Break establishes inner J and outer N without negated guard/decrease; continue uses the proper K. |
| Prerequisites / stages | Full earlier bundle is admitted and retained, including unused introduction goals and original closed-row graph. Exact per-VC authenticated direct requirements plus all prior extension support are checked transitively. Site is the earlier schedule boundary; no future introduction or arbitrary false premise repairs earlier evidence. No earlier validity is inferred under a later background. |
| Partial / total / model boundary | Partial fail gives no postcondition/returns fact; total body/mode checks forbid even dead fail and require every loop measure. Q includes return typing. Intended Nat/model and #21 soundness hypotheses remain open. All 37 cases, 17 expectations and 11 targets, including exact A37, are unchanged. |
| Translation validation | Separate `tv_algorithm` replays full R generation and uses #19 bundle/alignment/rule/basis for earlier rows and its local rule for every Algorithm occurrence. Exact authentic partition/state/path/assignment/origin/support match is mandatory. P may have an immediately stronger conjunction goal; this proves no P validity. |
| Partition / assumptions negatives | Missing/extra partitions return Unsupported with concrete domains; different correspondence returns both records. Extra premises/origins/support refuse. No formula-equality coverage, split/merge, group implication, ATP or production-layout requirement is invented. |
| Tests | Five draft test Algorithms / 34 independent case groups cover exact scalar formulas, old state/capture/Pick, nested heads and exits, partial/total, missing obligations/source/direct metadata, equal-formula coverage, dead loops, P-only false premise and reference replay. Existing staged/support/unsupported/manual cases remain in force. No semantic pass count is claimed. |
| Official processor comparison | **Blocked H2:** no complete authentic production verification-boundary export or lossless Algorithm semantic adapter. Synthetic pairs are never labeled actual P. Implementation delivery does not waive this acceptance criterion. |
| Proof / performance | Five explicit open refinement/coverage/simulation/termination/comparison/composition targets are in the implementation contract. Existing #21/#23/#24 targets remain open. Real cost metrics are unmeasured; no optimization, simplification, new process machinery or performance guarantee is added. |

Self-review repaired local draft authoring defects: reserved binding names,
an incorrect number of `end` tokens in an `else if` chain, and type-annotation
placement on assignment instead of declaration. Pinned grammar and separate
syntax-localization probes exposed these; they were not upstream bugs. The
loop union now explicitly refuses any absent required side record rather than
conditionally skipping it. Public identity-map checks bind complete maps to
independent input and agree on shared earlier IDs; equality of P/R maps alone
is not authenticity. The five-target contract retains stage-local validity
rather than claiming terminal-background validity suffices.

## Actual commands and results

Temporary review scripts, manifests, copies and logs are under `/tmp`; no
new review infrastructure or host semantics were added to the repository.

1. `git fetch origin main` and `git ls-remote origin refs/heads/main
   refs/heads/issue-22-tracer-algorithm-obligations`: exit 0 using scoped network
   escalation. Remote main equals the base above; no topic ref existed.
   `git rev-parse HEAD origin/main` also matched the base before edits.
2. `python3 /tmp/issue22_checks.py`: exit 0. **765 pinned upstream blobs**
   (available crates/specification/manifests/lock) matched their Git blob IDs;
   six new files passed direct-import/name/delimiter and **838 call-arity**
   checks. Exact authored copies were byte-checked. Separate prefix copies
   changed only ordinary predicate-call notation, retaining definition heads.
   The isolated probe dependency identities/checksums match the pin's lock;
   only the local launcher package is new. These are textual integrity checks,
   not lexical scope/type/semantic/proof checking.
3. `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline
   --locked --manifest-path /tmp/issue-22-probe/Cargo.toml`: exit 0. Built
   unchanged repository `tests/capabilities/parse.rs` as `tr06-syntax-probe`
   against pinned frontend/session/lexer, reusing cached dependency artifacts.
4. Both final syntax commands below exit **0 for their stated expectations**.
   Five authored files reject at the unchanged predicate-call pin; the fixture
   file is syntax-clean. All six separate prefix copies are **0 diagnostics /
   0 recovered nodes**, with unchecked imports. This accepts neither the five
   original rejected byte streams nor their dependencies. Initial localization
   runs found the local authoring defects described above; final logs replace
   those experiments.

| New file | Authored diagnostics / recovered | Prefix diagnostics / recovered |
| --- | --- | --- |
| tracer/algorithm_data.miz | 9 / 7 | 0 / 0 |
| tracer/algorithm_vcs.miz | 6 / 4 | 0 / 0 |
| tracer/algorithms.miz | 21 / 14 | 0 / 0 |
| tracer/algorithm_validation.miz | 15 / 10 | 0 / 0 |
| tests/tracer/algorithm_fixtures.miz | 0 / 0 | 0 / 0 |
| tests/tracer/algorithm_obligations.miz | 15 / 10 | 0 / 0 |

The existing prefix control is clean 0/0; invalid predicate-call and missing
return-semicolon controls reject with 2/2 and 1/0. Logs:
`/tmp/issue-22-authored-syntax.log`, `/tmp/issue-22-prefix-syntax.log`.

```sh
/tmp/issue-3-upstream-pin/target/debug/tr06-syntax-probe /tmp/issue-22-input \
  reject tracer/algorithm_data.miz reject tracer/algorithm_vcs.miz \
  reject tracer/algorithms.miz reject tracer/algorithm_validation.miz \
  clean tests/tracer/algorithm_fixtures.miz \
  reject tests/tracer/algorithm_obligations.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz \
  reject tests/capabilities/invalid_return.miz
/tmp/issue-3-upstream-pin/target/debug/tr06-syntax-probe /tmp/issue-22-prefix \
  clean tracer/algorithm_data.miz clean tracer/algorithm_vcs.miz \
  clean tracer/algorithms.miz clean tracer/algorithm_validation.miz \
  clean tests/tracer/algorithm_fixtures.miz \
  clean tests/tracer/algorithm_obligations.miz
```

5. `PYTHONDONTWRITEBYTECODE=1 python3 tests/corpus/run.py --launcher
   /tmp/issue-3-upstream-pin/target/debug/host01-syntax --launcher-sha256
   a1d83b38b8b3917465da2d4b6300479dcbfb1a6d3e3abbdb5a405c75eae07236
   --require-parser --report /tmp/issue-22-corpus.json`: exit 0, **37 available
   checks pass, 66 semantic groups deferred**, 103 considered. Existing
   invalid/unsupported/transport controls execute. Logs/report:
   `/tmp/issue-22-corpus.log`, `/tmp/issue-22-corpus.json`. The new 34 groups
   are draft Mizar-evo tests and are **not** counted in these 37 passes.
6. `PYTHONDONTWRITEBYTECODE=1 python3 -m host.wrapper ROUTE
   tests/capabilities/identity.miz --output /tmp/issue-22-NAME.json`, separately
   for `translate`/`runtime`, `production-export`/`export` and
   `check-translation`/`checker`: **each exits 2, unavailable**. Observed reasons:
   no reviewed Algorithm runtime/lossless codec; no suitable pinned production
   verification-boundary export; no reviewed Checker runtime/comparison schema/
   payload codec. No semantic result, production pair or accepted status is
   produced. The input is the existing Chapter 20 identity syntax probe,
   not fabricated production FOL or an Algorithm payload codec.
7. `python3 /tmp/issue22_docs_checks.py`: exit 0, eight documents / **141
   link targets**, balanced fences and pinned paths pass; a missing-target
   negative control rejects. All #21 Algorithm files match the base byte for
   byte, with 37/17/11 retained and five new suites / 34 draft groups.
   Final source/document/fixture integrity and staged `git diff --check` pass.
   All original #21 files are unchanged against the base. The complete change
   was reviewed against independent #21/Chapter 20 and #19 before push.

## Assurance, blockers and handoff

| Dimension | Actual status |
| --- | --- |
| Drafted | Independent scalar-block VC generation, occurrence metadata/package, conservative Algorithm comparison and 34 regression groups |
| Mechanically checked | Text/blob/direct-import/arity/document/whitespace integrity and bounded external syntax only; five authored new files reject, fixture syntax is clean with unchecked imports |
| Executed | Local integrity/build tools, pinned parser/syntax adapter and existing transport tests; **no semantic Tracer/Checker/Algorithm/MVM/ATP execution** |
| Proved | Nothing; implementation refinement, termination/determinism, source/step simulation, complete sufficiency and checker soundness remain open |

**L2:** authored predicate parentheses are blocked at the unchanged parser pin;
`tests/capabilities/invalid_predicate_call.miz` remains the small reproducer.
Syntax-clean copies with unchecked imports do not discharge dependency/core/
foundation/predicate-data executable binding obligations. **H1:** no reviewed
semantic runtime or lossless payload codec. **H2:** no complete genuine P export
or Algorithm adapter. **Authentication:** no authentic producer/consumer for
source/static/direct/core/export completeness, identity/interpretation or exact
whole invocation association. These are the existing [host capability
findings](../host/review.md#owner-capability-findings), not new authorization
to change upstream or dispatch dependencies.

#15 source fidelity, #21/#23 reference sufficiency, #24 implementation/checker
refinement and performance contracts, #7/#25 production evidence/Kernel
assurance and #26 composition remain separate. Unknown/unsupported/timeout is
not success; differential agreement or ATP success alone is not verification.
Independent audit follows the pushed branch; PR creation and owner's merge
remain outside this authorized task.
