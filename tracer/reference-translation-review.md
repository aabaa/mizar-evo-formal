# Issue #17 self-review and audit handoff

Scope: **TR-04/v1**, INIT-02/v1 S0 plus the reviewed resolved SRC-03/SRC-04 hook. Branch `issue-17-reference-fol-translation`, base `e31991f38a98da0ab4ef59a9f0673e46d97db7fd` (merged Issue #16/PR #43, including corrected Issue #14/PR #42). Specification/tool pin **`22d63fd0673b9b00e589ef4c363f67ca350277ec`** is unchanged. E1 uses the explicit owner overlay `f3cf0b613403c4643128dae491b25c4313d18b40`; D2 remains owner-decided at `589d2b234e858744c419ffa152bf45c3a57c0aa9`, with conditional definitions unsupported. No upstream files or existing formal definitions were changed.

## Protocol and review

Read Issue #17 in full first with `gh issue view 17 --repo aabaa/mizar-evo-formal --json number,title,body,state,url`. Sandbox networking failed; the scoped escalated retry succeeded. Read dependencies #14/#16 in full and confirmed both closed. Read AGENTS.md, README.md, docs/architecture.md, docs/roadmap.md, CONTRIBUTING.md, pin/fragment/Tracer contracts, corrected SRC-06 and reviewed TR-03 typing/completion contracts. Read downstream #20/#23 for fixture and semantic handoff. No task was delegated, no external message/comment was sent, and no upstream modification was attempted.

The repository protocol is [AGENTS.md](../AGENTS.md) and [CONTRIBUTING.md](../CONTRIBUTING.md): independent-specification self-review, exact revisions/commands and separate assurance dimensions. There is no additional checklist. This report is implementer self-review, **not independent audit or acceptance**. The user authorized branch push, but no PR creation, issue closure or merge.

Compared the implementation to pinned Chapter 14 §§14.5.2/14.7 (formula/guard translation), Chapter 16 §§16.3.3/16.4/16.5 (skeleton, scope and exact hints), Chapter 17 §§17.3.4/17.7 (full-type existence and registration), and the SRC-04 definition clause table for Chapters 7/9/10. Algorithm state, `as` annotations, recursion and partial execution follow Chapter 20 §§20.1.3/20.2/20.8/20.9. Read the independently drafted FOL binding/sequent and corrected staged origin judgments; production implementation behavior was not the oracle. [Implementation contract](reference-translation.md) contains full pinned citations.

| Issue requirement | Review evidence / limit |
| --- | --- |
| Independent AST-to-FOL | `trc_expressions` scans independently resolved S0 occurrences, preserving every formula constructor and guarded binder. No production FOL/elaborated input exists in any new routine. |
| Complete ordered obligations | S0 derives required domains independently from I, emits every leaf/omitted-proof claim, retains source-order IDs and checks each complete theorem. The resolved hook independently constructs every required goal kind; arbitrary supplied goal maps cannot select a subset. |
| Exact premise identities/context/provenance | I/E/R/T/V and F retain occurrence/core identities, repeated source citations, full lexical C, exact selected A, raw spans, origin witnesses, stage signatures and one shared assignment. Distinct equal facts retain their origins/support. |
| Corrected SRC-06 origins | Each generic premise uses `tr_premise_origin`; exact row-wise support and whole-stage edge support are computed, followed by `tr_staged_reference` over all rows/edges. A shape-valid ledger or tautological implication is insufficient. |
| Declaration/introduction/use separation | Goals/axiom are constructed against old/new signatures; own kind/ID/stamp and frozen type/static snapshot are checked by the corrected #14 gate. Later registration cannot repair a declaration; no goal is published as B. |
| Corrected TR-03 completion | `TrcTypeInputs` binds the whole Eligible tuple and seed witnesses. Prepare checks actual origins/table and completes once; query checks exact equality/completion before calling the raw helper. No re-saturation or completion flag. Every alternative support remains, with row-wise checking. |
| Pending versus accepted | There is no acceptance/proof-status field, evidence producer, `def_release`, routine reference proving, ATP or production verdict in the new generation path. External authentication premises are explicit and missing stamps block. |
| Examples/negative/unsupported | Seven test Algorithms, concrete 25/136-byte AST fixtures, missing-row and invalid/recovered/cyclic/unsupported mutations, false-premise/future-dependency refusals, staged goal omission and closure mismatch tests. All semantic comparisons remain unexecuted. |
| #13 isolation and #19/#20/#23 handoff | Resolved-record goal construction is separate from S0. [Contract](reference-translation.md) exports complete semantic metadata and [tests](../tests/tracer/translation.md) state downstream expectations; no new dispatch dependency. |

## Actual checks, 2026-11-30

- `python3 /tmp/check_tr04.py`: exit 0. **765** available specification/crate/manifest/lock blobs match the pin; **610** named definitions, **10,124** arity occurrences and delimiter/variable-token checks pass; **62** total Algorithm declarations. The only new recursive dependency is `trc_rewrite`'s explicit Algorithm self-call (§20.8), with termination unproved. Unknown-name/wrong-arity/unlicensed-cycle corruptions reject. The inherited 70 source / 50 environment expectations remain open. This temporary text checker performs no source semantics, dependency typing or Algorithm evaluation.
- A separate Git-blob comparison of all **4,857** available tracked files under `/tmp/issue-3-upstream-pin`, excluding generated target files, found **zero mismatches** with the Issue #2 cached commit/tree metadata. No upstream source/manifest/lock was patched.
- Direct defining-module inspection over all ten Tracer files and all relevant test modules passes. Removing `formal.source.environments` from `fol.miz` or `formal.foundation.collections` from regression imports rejects the missing `env_kind`/`lib_ok` owners. This checks actual direct imports, not merely a global known-name set; it does not establish module/type acceptance.
- `python3 /tmp/probe_tr04.py`: exit 0. Prepared exact authored copies in `/tmp/issue-17-input/src` and separate old-prefix localization copies in `/tmp/issue-17-prefix/src`. Authored bytes were compared exactly; dependency identities match pinned Cargo.lock.
- `CARGO_TARGET_DIR=/tmp/issue-3-upstream-pin/target cargo build --offline --locked --manifest-path /tmp/issue-17-probe/Cargo.toml`: exit 0. Builds this worktree's unchanged [syntax launcher](../tests/capabilities/parse.rs), using pinned `mizar-frontend`, `mizar-session`, `mizar-lexer`, edition 2026, direct-import lexical summaries, and no implicit core or semantic dependency checking.
- `python3 /tmp/check_tr04_docs.py`: exit 0; **98** local/pinned-link, anchor, reference and fence checks across seven documents, missing-file/floating-pin negative controls, seven test Algorithms / 43 draft checks and literal 7/84-token, 5/38-node table counts pass. This is text integrity, not AST semantic validation or byte-to-AST correspondence.
- `git fetch origin main` succeeded; `git rev-parse HEAD origin/main` returned the base above for both. `git diff --check` passed. Staged whitespace and exact remote branch-head checks are performed at commit/push handoff.

Final syntax commands (both exit 0 because the declared rejection/clean observations match):

```sh
/tmp/issue-3-upstream-pin/target/debug/tr04-syntax-probe /tmp/issue-17-input \
  reject tracer/fol.miz reject tracer/translation.miz reject tracer/goals.miz \
  reject tracer/obligations.miz reject tracer/conditional_types.miz \
  reject tests/tracer/translation_fixtures.miz reject tests/tracer/translation.miz \
  clean tests/capabilities/predicate_prefix.miz \
  reject tests/capabilities/invalid_predicate_call.miz reject tests/capabilities/invalid_return.miz

/tmp/issue-3-upstream-pin/target/debug/tr04-syntax-probe /tmp/issue-17-prefix \
  clean tracer/fol.miz clean tracer/translation.miz clean tracer/goals.miz \
  clean tracer/obligations.miz clean tracer/conditional_types.miz \
  clean tests/tracer/translation_fixtures.miz clean tests/tracer/translation.miz
```

| Exact authored input | Diagnostics / recovered | Result |
| --- | --- | --- |
| `tracer/fol.miz` | 36 / 24 | Rejected |
| `tracer/translation.miz` | 39 / 26 | Rejected |
| `tracer/goals.miz` | 36 / 24 | Rejected |
| `tracer/obligations.miz` | 33 / 22 | Rejected |
| `tracer/conditional_types.miz` | 15 / 12 | Rejected |
| `tests/tracer/translation_fixtures.miz` | 2 / 2 | Rejected |
| `tests/tracer/translation.miz` | 7 / 5 | Rejected |
| Prefix control | 0 / 0 | Syntax-clean, imports unchecked |
| Invalid-predicate / invalid-return controls | 2/2, 1/0 | Expected rejection |

Every authored file had an AST; that did not mean clean acceptance. Prefix copies of all seven files have **0 diagnostics / 0 recovered nodes**, with unchecked imports. Logs: `/tmp/issue-17-authored-syntax.log`, `/tmp/issue-17-prefix-syntax.log`. These copies change ordinary predicate application notation only, leaving definition heads intact. They neither accept the original bytes nor select a new grammar/tool pin. Initial probes caught and corrected reserved identifier/module spellings and nested `else if` drafting shapes; a fixture initially expected clean also rejects at its LIB-01 parenthesized predicate, so the final expectation correctly records rejection.

No dependency/type checker, MVM, interpreter, extraction, Tracer test, ATP or evidence checker was run. Re-running unrelated unchanged upstream checker/VC corpora would not discharge the new finite-decision/library/refinement obligations. Text/whitespace checks supply no semantic acceptance.

## Findings and explicit owner handoff

Recipient: **aabaa, project/upstream owner**, through this branch's independent audit handoff. No new task queue, external issue/comment, PR or upstream edit is created.

| Finding / minimal reproducer | Required disposition |
| --- | --- |
| L2 unchanged: `fol_context(G)` in `trc_universal_close`, or `lib_nat_add(a,b,it)` in the fixture abbreviation | Authored predicate syntax rejects at the old pin; prefix copies isolate it. The owner-approved parentheses direction remains pending upstream; no silent repin here. |
| L4 finite/library bindings: call `trc_close_formula` or test `trc_eligible` | Set projections/arithmetic and finite mathematical predicate gates have no demonstrated executable bindings/decision refinements. A mathematical `means` or syntax-clean Algorithm body is not an evaluator. Record casts and set/recursive loop typing also remain unchecked. |
| O2/L3 authentication: call `trc_translate_s0` without its exact stamp, or prepare types with an unauthenticated seed | Draft routines Block absent inputs. Synthetic test membership is an external hypothesis, never actual core/import/source/static/evidence authentication. Authentic producers remain unavailable. |
| Public request/diagnostic integration | These helpers are not a TR-01 wire-facing entry point. Profile/dependency decoding, authenticated producers and complete ordered public diagnostics remain blocked/deferred. A single #16 unordered failure witness must not be exported as a complete diagnostic sequence. This limit is not hidden behind `Generated` or acceptance. |
| Runtime/codec (#18) | No selected demonstrated Algorithm runtime/lossless payload codec at this pin. Execution of all 43 new checks and 31 inherited TR-03 comparisons is deferred; mathematical drafts do not require an unavailable runtime. |
| Enriched source/conditional definitions | Resolved hooks do not add source nodes. Keep unsupported; future D2 support must preserve explicit fallback, residual guard/overlap/definedness and full introduction support under its reviewed source interface. |

**Drafted:** 21 implementation Algorithms in five files, exact snapshot/semantic payload/helper definitions, two concrete unresolved AST fixtures, seven test Algorithms / 43 checks, and the semantic #19/#20/#23 handoff. **Mechanically checked:** only recorded text/blob/direct-import/whitespace integrity and bounded syntax observations; every original new implementation/test file rejects. **Executed:** local review/build/syntax tools only; no Mizar-evo Algorithm or semantic test execution. **Proved:** nothing.

Open obligations include helper existence/uniqueness and executable decision bindings, finite/recursive traversal termination and typing, capture avoidance and all FOL/SRC refinement targets, exact origin/coverage and declaration-extension correspondence, authenticated core/input/static producers, source-to-AST fidelity, runtime/codec, complete public diagnostics, and #23/#24 sufficiency/checker assurance. Neither ATP success nor differential agreement is claimed. Push delivers this explicitly bounded draft implementation for independent audit; it does not close #17, waive remaining work, authorize a PR or merge, or promote any proof status.
