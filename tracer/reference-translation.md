# Reference FOL generation: TR-04/v1

Issue [#17](https://github.com/aabaa/mizar-evo-formal/issues/17) builds on
merged #14/#16 at `e31991f38a98da0ab4ef59a9f0673e46d97db7fd`. See the
[TR-04 progress record](../README.md#reference-generation-and-comparison)
for implementation, syntax, execution and proof status, including the
[later contract checks](../README.md#proofs-and-evidence). The
[#17 review](reference-translation-review.md) records the original commands
and observations.

## Authority and scope

The specification/tool pin remains [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md). The input profile is the reviewed [TR-03/v1 profile](resolution-typing.md#authority-and-revisions): INIT-02/v1:S0, SRC-01/v1.1, SRC-02/v2 with the explicit E1 owner overlay, SRC-03/04/06 v1, LIB-01/v1 and FOL-01/02/03 v1. There is no new normative revision selection. The E1 task-contract overlay is `f3cf0b613403c4643128dae491b25c4313d18b40`; D2 at `589d2b234e858744c419ffa152bf45c3a57c0aa9` remains owner-decided, with conditional definitions unsupported.

| Decision | Independent specification |
| --- | --- |
| Variables, exact occurrence identities, separate term/citation lookup | SRC-02/v2; pinned Chapters 4/12/15/16, including [§16.4][proofs] |
| Equality, inequality, falsum, connectives and guarded quantifiers | [§§14.5.2, 14.7.3, 14.7.5][formulas]; [SRC-06](../formal/source/translation.md) |
| Leading universal/implication, conjunction-left and whole-goal `thus` | [§16.3.3][proofs]; `tr_skeleton_step`; other strategies explicitly unsupported |
| Exact `by` facts plus earlier `let` guards; omitted `by` has no proposition hints | [§§16.5–16.5.1][proofs]; `tr_citations`, `tr_type_context` |
| Registration existence/coherence; full-type guards and inhabitation | [§§17.3.4, 17.7][registrations]; SRC-03 and corrected SRC-06 |
| Fresh unary predicate/functor and unparameterized mode introduction | [§9.9][predicates], [§10.12][functors], [§7.9][modes]; SRC-04 and corrected SRC-06 |
| Pure local Algorithm state, recursion without a termination claim, explicit type annotations | [§§20.1.3, 20.2, 20.8–20.9][algorithm] |

Only S0 has an AST-to-bundle entry. Resolved registration/definition records have a separate hook; they add no source syntax or resolver. Unsupported forms include conditional definientia (even with `otherwise`), nonlocal citations, attributed source binders, applications, overloads/templates, reductions/structures and Algorithm source. #13 can extend the hook after its judgments/source contracts are reviewed. No production AST, elaboration, FOL, verdict or proof search is an input to reference generation.

## Implemented draft bodies

| File | Bodies and refinement boundary |
| --- | --- |
| [fol.miz](fol.miz) | Recursive set-coded FOL traversal for closing, opening with a free variable, shifting and single free-result substitution; right-fold guarded source binders; exact enumerated sequent and ascending-ID universal closure. Refines FOL-02 and `tr_bind_list/tr_sequent`. |
| [translation.miz](translation.miz) | Complete child-before-parent term/formula graph; residual skeleton; every assertion/`thus` and omitted-proof goal; exact citation identities, lexical contexts and pending dependencies; independent AST coverage check and complete per-theorem/staged checks. |
| [goals.miz](goals.miz) | Full guarded registration goals; all definition goal kinds; candidate defining formulas. Typed existence and uniqueness stay separate; equals retains static result typing even without optional coherence. |
| [obligations.miz](obligations.miz) | Origin-checked premise/support construction and complete resolved-record generation. Recomputes own goals/axioms before checking every declaration/extension against corrected #14. |
| [conditional_types.miz](conditional_types.miz) | Exact TR-03 input snapshot, seed origins and checked support table; one completed closure, then reusable eligible queries preserving every support alternative. |

The helpers return `lib_ok`/`trc_error`, as in #16. `lib_ok` means only completion of this internal semantic subtask. It is **not** the public TR-01 `Generated` envelope, an authenticated receipt or an accepted theorem. Mathematical predicate tests require finite decisions and executable library bindings. See [TR-04 progress](../README.md#reference-generation-and-comparison). Type annotations on decoded signature/extension/result records create further checking obligations; syntax-clean notation does not discharge them.

`trc_translate_s0(I,E,S,V,binding,B,authenticated)` first uses #16 structural/environment/resolution gates. It then requires the exact `trc_s0_stamp` in the external authenticated-input premise. That stamp covers the actual source/environment, signature/vocabulary, request binding and justified background, including core/import meanings. Missing authentication blocks. A fixture may explicitly assume a synthetic stamp. See the README for [core bindings](../README.md#foundations-and-logic) and [availability of producers that authenticate TR-04 input artifacts](../README.md#reference-generation-and-comparison). Set membership implements the explicit **input hypothesis**, not its authentication. The request decoder must bind `binding` to exact bytes/dependency/profile/implementation revisions. See [transport status](../README.md#transport-parsing-and-tests).

The result's `TrcReference` retains I/E/S/V, resolution R, exact binder allocation G, expression table T and term guard table; `TrOriginData`, raw rows O, closed sequents Q, ascending source-event row order, and one symbolic shared-assignment identity `(binding,G)`. S0 expression provenance is keyed by original occurrences; injected guards link to the corresponding binder/term through I and the guard table. R/E retain equality's source/core identity even though FOL equality is primitive; V retains source-to-FOL predicate identities. Nothing is renamed by spelling.

## Exact premises, contexts and coverage

Every row retains `tr_row(G,A,p,K,origin)` and is closed as `close_G((AND A) -> p)`. One assignment binds the entire implication. Premise enumeration follows earlier `let`/binder order and then the exact source citation order, retaining repeats in the chosen conjunction. Allocation IDs close in ascending order; the last becomes outermost. Registration guards order signed literals by predicate serial, then polarity. Thus set traversal does not choose formula syntax. Equality/inequality and guards are never simplified away.

S0 constructs F independently: constant signature schedule, original source/node/span provenance at every event, full active lexical assumptions/guards C at each step, and exact premise witnesses. C includes all earlier assumptions even if absent from explicit `by`; A contains precisely earlier type guards and the explicitly cited propositions. An earlier assertion carries its own pending row and exact transitive support. Equal proposition formulas retain distinct origin witnesses; repeated written references remain in I/R. Assumptions/guards leave scope with the proof; the theorem label never becomes a premise or exported fact.

`trc_s0_coverage` derives the required key domain from I without reading O/Q to select goals. It requires exactly that domain for both graphs. The final gate also checks each complete theorem projection with `tr_theorem`, the full `tr_bundle`, and `tr_staged_reference`. Every unused assertion, omitted-justification leaf and introduction side condition remains in R. A residual goal at `end` is unsupported by this skeleton; even an empty proof of true does not become an empty successful theorem bundle.

The resolved hook takes an independently authenticated complete event/record plan F, registration events/positions, exact premise enumerations and failed keys. The `trc_resolved_stamp` binds them all. Source-to-record fidelity/coverage, lexical contexts, static receipts and order are external hypotheses; no elaborated output may supply them. Goal formulas and their required kinds are constructed from the records, never selected from supplied or production FOL. Declared goal maps/axioms in extension records must equal those independently constructed candidates. Duplicate/missing goal IDs, extra/missing enumeration rows, failed/future/missing dependencies and invalid origins block the complete result.

`trc_obligation` projects A from the exact witness set, checks each `tr_premise_origin`, and computes K as precisely witness supports, transitive direct side support and **all earlier extension-edge supports**. The final staged gate checks every row and every extension, not just ledger shape. Unjustified falsum, vanished contexts and fresh symbols before their signature stage cannot license a row. A genuinely pending false goal can remain in R without becoming true or accepted.

Old-signature introduction goals bind the declaration's own stamp/event/kind/span and empty closed context. Full parameter/result/mode inhabitation and static dependencies must precede the frozen declaration event; all own goals precede extension. Later registrations cannot repair that snapshot. Defining formulas are conditional edge data, never additions to unconditional B. Every edge and its complete support remain in F even when no later row uses the symbol. No routine proves earlier pending goals, calls `def_release/typ_activation`, or assigns proof status.

## Reusable conditional typing

`TrcTypeInputs` represents the complete [TR-03 Eligible tuple](resolution-typing.md#completed-closure-input-contract-b1-option-b), including F/ledger/failures/visibility/positions/IDs/site, S/V/G, full C, shared assignment identity, frozen W, exact initial facts/table and seed-origin witnesses. Authentication covers the entire record. Each seed annotation has its exact signed formula and admissible premise origin with the same support. Each table row is checked through `tr_registration_use` at this site, with exact full transitive support.

`trc_prepare_types` establishes these input gates, checks the independently supplied table equals #16's constructed table, saturates **once**, and retains `(inputs,facts)` only if `trc_completed` holds from the actual seed. `trc_query_type` requires the requested and retained snapshots to be equal and Eligible before calling #16's raw query. It never saturates again. Every returned alternative support is checked row by row; exact attributed inhabitation remains distinct from existing-term classification. An arbitrary fixed point, unsaturated/conflicting facts, changed seed/context/site/signature/table/assignment or missing authentication blocks. No completion bit or accepted environment is produced.

S0 needs only bare-object guards, so it does not run conditional registration closure. Resolved source applications remain unsupported; their future producer must use these wrappers and retain each selected support in the row's exact side/witness input. This is not permission to inject conditional closure facts into B or into S0's explicit hint set.

## Comparison handoff and remaining limits

#19 receives the complete O/Q and their exact domains/order, I/E/R/T/V, F's stage signatures/full contexts/provenance/witnesses/direct supports/extensions, and the common assignment identity. Resolved results retain F plus O/Q/order, including every goal and edge prerequisite. This supplies the correspondence for correctly closed complete sequents and conditional model extensions. The required comparison direction remains `B |= All(P) -> All(R)` with independently justified signature/assignment/background alignment; this code performs no P/R comparison. #20 receives the [regression calls and traces](../tests/tracer/translation.md); the [roadmap](../docs/roadmap.md#assurance-and-composition) assigns source meaning and staged sufficiency to #23 and termination and refinement proofs to #56.

Internal return tags cannot substitute for TR-01 request decoding, profile/artifact authentication or complete ordered diagnostics. #16 can return one of several unordered failure witnesses; no full public diagnostic sequence is fabricated from that one witness. A wire-facing caller cannot advertise a conforming `Generated` result until these gates and #18's runtime/lossless codec are supplied. Host code, an ATP or production agreement cannot fill these semantic gaps. Source-to-AST fidelity remains a trust assumption for any future external-parser demonstration; the supplied fixtures are hand-authored and bypass parsing entirely.

[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
