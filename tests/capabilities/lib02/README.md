# LIB-02/v1 author capability checks

Refs [#38](https://github.com/aabaa/mizar-evo-formal/issues/38),
the [staged plan](../../../formal/representation-refactoring.md) and existing
[audit evidence #63](https://github.com/aabaa/mizar-evo-formal/issues/63).
Unsigned author evidence; independent audit and plan review are pending.
This report adds observations without changing historical or signed text.
**The implementation slice is blocked; #38 stays open.**

## Reproduction and identity

From the `issue-38-lib-02` worktree root:

```sh
bash -n tests/capabilities/lib02/check.sh tests/parsing/subsettrans/proof-checks.sh
bash tests/parsing/subsettrans/proof-checks.sh --lib02-pin
```

[check.sh](check.sh) extends the existing #60 proof-check entry point with
an isolated pin-only profile. It builds the unchanged
[LIB-01 syntax launcher](../parse.rs) and
[#60 local type launcher](../../parsing/subsettrans/types.rs) against only
`/home/nakasho/orchestration/mizar-formal/upstream-pinned`, requiring clean
HEAD `22d63fd0673b9b00e589ef4c363f67ca350277ec`, tree
`66a834ce653e86ebf4b8a3555feba0e67c6519fb`. No clone, source transformation
or build output is written into upstream. All build files, inputs and streams
are in a fresh `/tmp/lib02.*` directory. Its printed path is convenience;
the tracked script and fixtures reconstruct the inputs without that directory.
The seed is upstream's Cargo.lock; an offline build adds the probe package,
then the locked offline build succeeds. The package identity check finds
only `lib02-probe 0.0.0` added, with no changed dependency versions,
registry sources or checksums. Rust/Cargo are 1.99.1; parallel build jobs=2,
incremental compilation disabled, dev debug=0. Edition is 2026.

Tested Formal input baseline is `be568c223111c4fd6f8a8913d689d5f6ac1f0262`,
tree `483f03a3013764e601133f32151d39c5d228cc62`, plus the new fixture bytes
identified in [results.txt](results.txt). Those bytes are committed with
this report. The scripted run is `lib02.nSNogbdq`, attempt 1, tool session
46796 on `dev-linux1`. It exited 0 after asserting every expected stage,
diagnostic pattern and refusal status. Both raw streams and per-command
statuses/timestamps are retained in results.txt, including empty streams.

The launcher sources match the previous unit's copies in
`~/orchestration/mizar-formal/checks/formal-pr96/` at
`941fbeda6b3543421f6a40690ac9d48d160d0e5e` (byte comparisons passed).
Their hashes are in results.txt. The previous unit's historical processor
comparison profiles require other upstream revisions; they were not run
under this dispatch's pin-only boundary and their recorded evidence stands.
No all-file evidence census or self-audit was run.

## Expectations and observations

The independent starting points are pinned
[Structure §§5.2, 5.7–8][structure],
[Template §§18.8–9, 18.11][template],
[Algorithm §20.1.1][algorithm], and the
[existing LIB-01 controls](../README.md). The checker result is an
observation of a capability, not the authority for a semantic definition.

| Exact input or deterministic construction | Expected boundary from the specification | Observed syntax / local intake or typing |
| --- | --- | --- |
| [row.miz](row.miz): five set fields and one goal selector Algorithm | Structure declaration/selector syntax is described in Chapter 5. A usable row view additionally needs checked source types and a proved set codec. | AST present, 0 diagnostics/0 recovered; Algorithm collected. Type check exits 1 at `algorithms.unsupported_source_types`. No lowering or codec/refinement check reached. |
| [template.miz](template.miz): type-parameter identity with `[T]` | §18.8.4 and §20.1.1/A.20 explicitly provide the bracket suffix. Identity needs no arithmetic or collection library. | AST present, 3 diagnostics/2 recovered. At byte 229, `[`, the frontend expects `do`/a return type/body statement. Local type launcher exits 1 at `unclean syntax`. Report an upstream capability gap for this exact form/revision; no general theorem about Template support. |
| [scheme.miz](scheme.miz): open predicate schema with `[T,P]` | §18.8.2 examples have bracketed theorem names, but §18.11 `theorem_item` grammar has a bare `label_identifier` immediately followed by `:`. This specification ambiguity must be resolved by the owner. | AST present, 3 diagnostics/2 recovered; at byte 211, `[`, expects `:`/a theorem formula. Type launcher exits 1 at `unclean syntax`. This is not classified as a proved conformance defect. |
| Delete only `[T,P]` from the schema label | Diagnostic localization of the prose/grammar mismatch, not a replacement induction implementation. | Clean syntax; exits 0 with `collected Algorithms: []`. No theorem checking or scheme instantiation was invoked. |
| Replace row field `origin` with a second `support` | A duplicate field name cannot name the five distinct fields. Syntax may still parse before declaration rejection. | Clean syntax; exits 1 at `DuplicateDeclaration support`, then `declarations`. This refusal is at the intended declaration boundary. |
| Unchanged `identity.miz` | Baseline bounded `object` identity profile. A lowerable body alone supplies no accepted contract. | Clean syntax; local type check and Core lowering exit 0, `core diagnostics=0 seeds=0`. No proof or runtime execution. |
| Change only `object` to `set` in identity | Isolate set-valued source support without Structure, imports or templates. | Clean syntax; Algorithm collected; exits 1 at `algorithms.unsupported_source_types`. |
| Unchanged `invalid_return.miz` | §20.2.6 requires the omitted statement semicolon. Rejection requires diagnostics even with an AST and no recovered node. | AST present, 1 diagnostic/0 recovered; local intake exits 1 at `unclean syntax`. |
| Unchanged `predicate_prefix.miz` and `invalid_predicate_call.miz` | Historical A.9 prefix control and pending parenthesized extension remain distinct; no language repin. | Prefix clean; call-style AST present, 2 diagnostics/2 recovered. Syntax only, not dependency/definition acceptance. |

The ten syntax observations comprise six clean and four rejected inputs.
The eight local intake/type observations comprise two exit-0 controls and
six refusals. The unbracketed control contributes **collection only**;
only object identity reaches local type/Core checking. The row and plain-set
identity refusals block a checked executable view. Neither exit-0 observation
proves a mathematical statement or advances an existing proof count.

The row-view migration additionally needs both round trips, equality of
all old fields, malformed-code refusal and the executable operation
refinement in the plan. No such checker/codec acceptance is claimed.
The Template/schema observations do not supply a checked finite induction
binding. No code is substituted into production definitions to bypass
either limitation. The reproducers and spec references above are prepared
for the orchestrator's existing #38/#63 handoff. This run posted no comments
or upstream reports; no upstream fix or cross-revision repair was tested.

## Other unit verification and status

The previous unit's stored AST/contract checks were run from its own root:

```sh
cd /home/nakasho/orchestration/mizar-formal/checks/formal-pr96
python3 -B -m unittest discover -s tests/parsing/subsettrans -p test_observation.py -v
```

Result: 17 tests passed, exit 0. The same command from the current worktree
root also passed all 17. These are overlapping tests on two checkouts,
not 34 distinct cases or new source-fidelity proofs. They include altered
binder kinds, citation position, coordinates, child/operand references,
missing/duplicated/recovered nodes and token-preserving wrong grouping.
No external processor or Algorithm is invoked by these stored-fixture
checks. Their results cannot prove this unit's proposed representation
equivalences. Shell syntax and `git diff --check` also passed.

**Drafted:** plan, exact mathematical preservation obligations and three
capability inputs. **Mechanically checked:** the bounded stages listed
above. **Executed:** unit-test/check software only. **Proved:** no new
theorem, postcondition or representation equivalence. Formal definitions,
theorem statements, external AST/comparison/codec contracts and all pins
are unchanged. No local/linked source proof, pilot execution, independent
R generation or P ⇒ R validation was attempted. #38's acceptance still
requires independent plan review and migration of a supported slice with
its semantic correspondence established.

## Passive parallel-evidence/v1 notes

Project references reuse [Formal #38](https://github.com/aabaa/mizar-evo-formal/issues/38)
and [audit evidence #63](https://github.com/aabaa/mizar-evo-formal/issues/63).
Proof-target references reuse `TrRowDef`/`TrcRowSupportDef`,
`AssureAlgorithmOnPath`, `DefOldFormulaPreserved`, `PlanOldTermPreserved`
and `TvStageEmbedding` at statement revision `be568c223111c4fd6f8a8913d689d5f6ac1f0262`.
The proposed correspondence statements are drafts in the plan, not newly
proved targets. Scope/acceptance boundary is LIB-02/v1 at edition 2026:
local capability checks, with semantic migration/proof and independent
review outside the observed result. Pin/head/input/run/attempt/host are
identified above and in results.txt; actor is Codex `/root`, task session
`I38-issue-38-lib-02-20261219`, without subagents.

| Step | Offset-bearing start / end | Source and observed/inferred status |
| --- | --- | --- |
| Shared preparation | `2026-12-19T22:53:01.690669636+09:00` / `2026-12-19T22:53:29.848365245+09:00` | Observed process bounds for fresh offline/locked builds in results.txt. Unallocated to proof targets. Existing checkout, Cargo cache, previous launchers, initial reads and exploratory `/tmp/i38-build` preparation are also shared; their attributable time is 未計測 because target allocation was not instrumented. |
| Verify, scripted attempt 1 | `2026-12-19T22:53:29.880891121+09:00` / `2026-12-19T22:53:29.944489845+09:00` | Observed syntax/intake/type subprocess bounds; per-step ranges and exits are in results.txt. This is neither a benchmark nor proof time. |
| Verify, inherited 17-test commands | 未計測 / 未計測 | Observed exits/results in tool output; offset start/end were not instrumented. Existing evidence stands; no rerun to repair the missing timing record. |
| Proof | 未計測 / 未計測 | No proof invocation; correspondences remain planned. A syntax/type refusal is not an attempted or failed semantic proof. |
| Fix | 未計測 / 未計測 | No upstream or semantic implementation fix. Clarifying the prose/grammar ambiguity in this report was documentation work without per-edit timing; its cost must not be inferred from process timings. |
| Review | 未計測 / 未計測 | Independent review/audit is the orchestrator's pending step; none was performed here. Spec inspection while drafting is author preparation, not an independent review. |

The [research agenda](https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md)
was read on 2026-12-19 (blob `a471b90463613e371a50acb5863f89400ae6f3b5`).
This report adds only the missing reproduction and stage boundaries for
E1/D1-related preparation; it supplies no new research score or benchmark.
CPU model, peak memory, proof effort, human readability/productivity and
speedup are 未計測: no resource profiler, proof run, participant study or
comparable parallel baseline was collected. No missing value is inferred
to be zero, and shared preparation is not divided among proof targets.

[structure]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[template]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
