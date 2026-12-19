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
bash -n tests/capabilities/lib02/check.sh
bash -n tests/parsing/subsettrans/proof-checks.sh
python3 -B -m unittest discover -s tests/capabilities/lib02 -p test_diagnostic_positions.py -v
```

The original measurement command was
`bash tests/parsing/subsettrans/proof-checks.sh --lib02-pin`.
Its saved evidence stands; do not rerun the full profile to repair a record.
The [Z1 addition](#inputs-raw-evidence-and-stage-reach) below measures only
the three previously missing Template conditions.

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
| [template.miz](template.miz): type-parameter identity with `[T]` | §18.8.4 and §20.1.1/A.20 explicitly provide the bracket suffix. Identity needs no arithmetic or collection library. | AST present, 3 diagnostics/2 recovered. All three diagnostics point to [229,230), the return-type `T` (hex `54`); `[T]` occupies [219,222). Local type launcher exits 1 at `unclean syntax`. The saved positions do not establish the bracket as the stop cause. See the Z1 comparison below for the bounded capability finding. |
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

## 12/20 第1回・Z1 — additional measurements

This unsigned author addition addresses [PR #141 Major-01][review] and
[Formal #60's Z1][z1], using [Y5's three-stage evaluation][y5].
It changes no formal definitions, pin, TCB, axioms, inference rules or
acceptance criteria. The baseline is Formal
`fee509036b0d310643de64676108157c2c7af695`, tree
`8e790732c8ed618d6bb2dba8996d8f57673f6d1c`, plus the committed additions.
The fragment remains LIB-02/v1, edition 2026. Specification and processor
both remain `22d63fd0673b9b00e589ef4c363f67ca350277ec`, tree
`66a834ce653e86ebf4b8a3555feba0e67c6519fb`.

### Inputs, raw evidence and stage reach

Condition 1 reuses the original run's exact syntax and local-intake evidence
in [results.txt](results.txt); it was not rerun. That file is untouched
(SHA-256 `2ae0d6af4a3129da4ddf13e8c65e23688cd3f7dc45936ecd76de14eff00b495c`).
Conditions 2–4 retain every byte except the indicated header replacements.
Exact added inputs, all new raw streams/statuses, build identity, commands
and process timestamps are in [z1/results.txt](z1/results.txt).

| Condition / exact input | Header | SHA-256 |
| --- | --- | --- |
| 1 [original](template.miz), reused | `lib02_identity[T](x) -> T` | `39ecc7f3072c3e9ef1fcc9882db0c8b4d8dccebc87a51cbad4506660f371976d` |
| 2 [no brackets, T](z1/template_no_brackets_t.miz), added | `lib02_identity(x) -> T` | `85f4ef4eee641f1bfcbc902e707bb9431d77843cf1374efda014f888d64f4195` |
| 3 [brackets, set](z1/template_brackets_set.miz), added | `lib02_identity[T](x) -> set` | `5340ba85d26ca723fb1c7baf5ebf0569ad6ae6541e052b893bfae791e2aefe6d` |
| 4 [no brackets, set](z1/template_no_brackets_set.miz), added | `lib02_identity(x) -> set` | `1e40dd2282046e7e2c2d0c98f6c183a0a504d6580c10cab5e462d545de920edd` |

Positions are zero-based, half-open **byte** intervals into each exact input.
Diagnostic/recovery counts below are frontend counts; the terminal local
launcher error is listed separately. A syntax launcher's exit 0 means its
observation/expectation protocol completed, including rejected syntax.
Syntax exits are batch exits: the original ten-input batch for 1 and the
new three-input batch for 2–4. Local-launcher exits are per input.

| Condition | First diagnostic interval / actual bytes | Diagnostics / recovered nodes | Syntax | Declaration | Algorithm collection | Type checking | Core | Exit: syntax / local launcher |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 reused | [229,230): `T`, hex `54` (all 3 diagnostics) | 3 / 2 | AST present, rejected | Not reached: unclean syntax | Not reached | Not reached | Not reached | 0 / 1 (`unclean syntax`) |
| 2 added | [226,227): `T`, hex `54` (all 3 diagnostics) | 3 / 2 | AST present, rejected | Not reached: unclean syntax | Not reached | Not reached | Not reached | 0 / 1 (`unclean syntax`) |
| 3 added | None; no diagnostic-position bytes | 0 / 0 | AST present, clean | Local shells/signatures collected without declaration diagnostics | `["lib02_identity"]` | Reached, refused: `algorithms.unsupported_source_types` | Not reached: typing refusal | 0 / 1 |
| 4 added | None; no diagnostic-position bytes | 0 / 0 | AST present, clean | Local shells/signatures collected without declaration diagnostics | `["lib02_identity"]` | Reached, refused: `algorithms.unsupported_source_types` | Not reached: typing refusal | 0 / 1 |

For 1 and 2 the first diagnostic is `expected do before algorithm body`;
the other two say `expected algorithm statement` and
`expected algorithm return type`. These messages identify the observed
syntax stop, not an authenticated root-cause explanation.

| Condition | Established by this comparison | Not established |
| --- | --- | --- |
| 1 | Diagnostics identify return-type `T`; removing `[T]` alone in 2 retains the syntax refusal. | The bracket is the cause; all Template forms are unsupported; semantic invalidity. |
| 2 | The same three diagnostics follow the shifted return-type `T`; a bracket is not necessary for this refusal. | Semantic permission to omit schema parameters; the parser implementation's internal root cause. |
| 3 | Replacing return `T` by `set` alone makes syntax clean with `[T]` retained; the bracket is not sufficient for this syntax refusal. Local typing then refuses this exact source. | Generic `T`-to-`set` validity; which source-type feature triggers typing refusal; selector correctness or Core behavior. |
| 4 | Syntax remains clean without brackets; local typing refuses this exact source. | An accepted non-template replacement; omission validity; which source-type feature triggers typing refusal; Core behavior. |

Within these four exact inputs, syntax outcome tracks the `T`/`set`
return-type change, independently of bracket presence. This localizes a
capability gap for the specified original form. It does not establish a
general failure mechanism for named types or Templates.

### Y5 evaluation

The independent authorities are [§18.8.4][template] and
[§20.1.1/A.20][algorithm] for the schema suffix and Algorithm grammar,
§20.1.2 for the return-expression type, and
[§18.2.2/§18.10.2][template] for arbitrary type parameters and their guards.
The [type hierarchy §3.4][types] separates `set` from Structure types.

| Input | 1. Mathematical validity and assumptions | 2. Current-processor acceptance | 3. Spec-level independent evidence authentication |
| --- | --- | --- | --- |
| 1 original | Informal identity argument: for an admissible inhabited type T and x:T, returning x preserves T and gives result=x. The specified suffix is present. No mechanically checked contract or theorem. | Syntax rejected at the pin, before declarations; details above. | No proof evidence produced or submitted to an independent evidence checker; verdict not reached. Author byte/log regression checks position correspondence only. |
| 2 mutation | The same abstract identity argument is possible, but this source omits the schema suffix required by §18.8.4/§20.1.1. It is not an established valid template declaration; optional grammar alone does not grant that semantic permission. | Syntax rejected; semantic checking not reached. | No proof evidence; independent authentication not reached. |
| 3 mutation | Equality result=x is trivial for identity, but x:T does not guarantee x:set for arbitrary T (Structure types are not subtypes of set). Returning x as set is not justified without an additional restriction. No universal well-typed identity of this signature is established. | Clean syntax and local collection; type checker refuses the source-type profile. This refusal does not diagnose or prove the semantic mismatch. | No proof evidence; independent authentication not reached. |
| 4 mutation | Same missing return-type guarantee as 3, plus the omitted schema suffix as in 2. Clean parsing cannot establish validity. | Clean syntax and local collection; type checker refuses the source-type profile. | No proof evidence; independent authentication not reached. |

These are local capability observations, separate from strict source
certification. No Mizar Algorithm runtime, linked source check, local or
linked source proof, pilot execution, independent R generation or P ⇒ R
validation occurred. Formal definitions and representation obligations are
unchanged; mathematical drafts remain drafts. Independent Z2 N1 audit and
owner disposition remain pending. #38 stays OPEN; no merge is performed.

### Reproduction, exception and regression

To reconstruct only the three added conditions in a fresh environment:

```sh
bash tests/capabilities/lib02/check.sh --template-z1
```

This is a reproduction recipe, not a request to repeat saved measurements.
It shares the original pinned launcher sources, Cargo.lock seed, offline
build recipe and capture helper. These could share parser/capture defects;
no independent source-to-AST assurance follows. The new build used Rust/Cargo
1.99.1, jobs=2, incremental=0, dev debug=0 and the same lock hash as the
original run. Upstream HEAD and worktree were checked clean before and after.

Run `lib02.6MLyXbFY` initially stopped before parsing because I named the
added modules with hyphens: `InvalidNamespaceComponent`, syntax exit 101,
script exit 1. The failure's empty stdout, stderr, input hashes and timestamps
are preserved separately in z1/results.txt. The cause was fixed by naming
them with underscores. The continuation used the same binaries, `observe`
mode and only the three unmeasured inputs. It exited 0 for the syntax
batch and captured the three exit-1 local checks. No build, original input,
full suite or already measured condition was repeated to repair this defect.

The [regression](test_diagnostic_positions.py) reads the retained logs and
input **bytes**, verifies all Template diagnostic spans, counts, hashes and
the exact three header mutations, and rejects the old `[` attribution,
a range shifted onto the bracket and an out-of-bounds range. It also keeps
the separate Scheme bracket observation distinct. It invokes no processor.
The two shell files are syntax-checked individually by the commands above.
Actual validation: both `bash -n` commands exited 0; all four new regression
tests passed (exit 0); `git diff --check` passed. The historical 17-test
suite and 99 launcher checks were not rerun.
Process timestamps are not proof or performance measurements; proof effort,
peak memory and human productivity remain unmeasured. No new research score
or theorem count is assigned.

[structure]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[template]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md#34-radix-types
[review]: https://github.com/aabaa/mizar-evo-formal/pull/141#issuecomment-7869748228
[z1]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7869757055
[y5]: https://github.com/aabaa/mizar-evo-formal/issues/60#issuecomment-7867330193
