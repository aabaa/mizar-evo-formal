# Development order

GitHub Issues are authoritative for dependencies and completion. This is an execution guide, not another task queue.

Issue #60's [migration and assurance design](migration-assurance.md) covers
the frozen baseline, processor #32 and the approved #33 design pending
integration and admission. The [chain and predicate work](migration-assurance.md#ordered-predicate-chains)
remains in X-FORMAL. The [strict importing pilot](migration-assurance.md#strict-subsettrans-pilot)
needs only the features its actual sources and prerequisites use. The
[M1c scheduling proposal](migration-assurance.md#m1c-scheduling-proposal)
awaits separate owner and Muse review. Existing dependencies and release gates stand.

After #1, perform #2 first: pin the upstream specification and inventory supported fragments. Its [reviewed pin](upstream-spec.md), [INIT-02/v1 matrix](supported-fragments.md) and [owner findings](parser-boundary.md) record the scope and limitations; GitHub issue state remains authoritative for completion.

After #2, #3 (library/capability probes) and #4 (FOL syntax) can proceed independently. For one spare local slot, prefer #4 then #5 and #6 while the upstream runtime is unavailable; #3 can still draft definitions and probe available routes. #8 can start after #4, alongside #5. #9 follows #8; #10 waits for #2/#3/#4/#8. #7 follows #5/#6. These are opportunities, not instructions to run multiple agents on the same slot. The revised #3 interface received owner review and was merged in PR #30 (`d5e9407`), satisfying the earlier #5 hold; [FOL-02/v1](../formal/fol/binding.md) drafts against that interface, with mechanical acceptance and proofs still separate.

Next, #11 follows #6/#9, #12 follows #6/#9/#11, and #14 follows #5/#6/#8/#9/#11/#12. #13 extends the formal fragment after #11/#12 and is not a prerequisite for the initial #14 fragment.

[SRC-05/v1](../formal/source/elaboration.md) (#13) now drafts independent
ordinary-root overload, non-structure coercion, explicit value-template and
guarded unary-chain reduction families. The bounded scopes, 45 hand cases,
44 open expectations and 18 open targets add no S0/Tracer/Checker support.
Authored syntax, dependency/type/proof checking, source/receipt authentication
and semantic execution remain blocked/deferred separately; see the
[self-review](../formal/source/elaboration-review.md). Further family extensions
must retain the pin and unsupported boundaries rather than treating this
draft as full Chapter 18/19 or general-reduction support.

Reference Tracer implementation: #16 after #8/#9/#11/#12, using hand-authored unresolved ASTs; #17 after #14/#16. #14/#17 retain independent reference semantics and generation. E1's spelling-sharing policy is owner-decided (PR #34); #16 now supplies [TR-03 draft routines](../tracer/resolution-typing.md) and aligns SRC-02/v2 lookup/fixtures under the explicit owner overlay at `f3cf0b613403c4643128dae491b25c4313d18b40`, preserving separate term/citation identities and same-role rules. The normative specification/tool pin is unchanged; executable bindings, runtime and proofs remain blocked/deferred.

[TR-04/v1](../tracer/reference-translation.md) (#17) now drafts the S0 expression/complete-obligation Algorithms and the separate resolved registration/definition hook, with corrected staged origins and reusable exact-input type closure. [Regression calls](../tests/tracer/translation.md) remain unexecuted. Public request/diagnostic integration, authentication, executable bindings/runtime and #23/#24 proofs remain blocked/deferred; no issue closure or assurance promotion follows from this draft delivery.

Primary comparison route: #18 after #10 owns thin host transport, the syntax-only parser adapter and actual production FOL export integration only. #19 follows #17/#18 and owns the production comparison interface, semantic adaptation and separate pure Algorithm Translation Checker. Start with structural/alpha identity and exact context matching; add justified local rules/certificates and split/merge coverage only as needed. Check B |= All(P) -> All(R), with justified signature/background/context alignment, correctly closed sequents, complete coverage and all prerequisites. Production export is untrusted. General FOL implication is undecidable; no complete prover or guaranteed speedup is promised. Missing export/runtime/codec is an explicit blocker, not a host semantic fallback.

[TR-05/v1](../tracer/validation.md) (#19) now supplies draft common-signature identity-aligned comparison Algorithms and mathematical admission/rule/basis judgments. Complete #17 input/output association is retained for S0 and resolved records; 54 draft comparisons are unexecuted and nine soundness/embedding/closure targets remain open. Runtime/library/codec, authentic inputs and genuine complete P remain blocked. No semantic check, issue closure or proof follows from draft delivery; see the [self-review](../tracer/validation-review.md).

#20 follows #2/#8/#10: grow parser-free reference and paired P/R fixtures first, including direction, coverage, extra-premise, guard, scope and cyclic-prerequisite negatives; activate actual source/export fixtures as #18/#19 become available. Defer #15 (source-to-AST assurance, P2) until after the AST-first route is established; its hard prerequisites remain #3/#8/#10, and it is not a prerequisite of #16/#17 or parser-free comparison designs.

Algorithm semantics and assurance: #21 after #6/#14; #22 after #17/#21. These extend reference semantics/VC generation to Algorithm source later, without expanding current S0. #23 after #14/#21 owns reference obligation sufficiency and conditional composition; #56 succeeds #24 after #17/#19/#22/#23 and retains reference refinement and checker soundness, including every accepted rule, mapping, closure and coverage. #24 closed only its reviewed draft-contract milestone. Stage declarative S0 proofs before Algorithm VCs without waiving the final prerequisites.

[ASSURE-01/v1](../formal/soundness.md) (#23) supplies derivation drafts,
missing local helper statements, conditional composition bodies and a concrete
STG1 semantic instantiation. All proofs remain open; fixed-toolchain syntax
rejection and foundation/FOL/source proof dependencies remain explicit in its
[self-review](../formal/soundness-review.md). This delivery does not complete
#23's soundness proofs, waive acceptance criteria or add a dispatch dependency;
#24/#37 reuse the same targets and unresolved obligations.

Kernel/evidence assurance is separate: #7 defines the evidence calculus, and #25 follows #7; ordinary structural translation validation does not require production certificate replay, an independent ATP pipeline or re-proving R. Optional ATP bridge search requires independently checked evidence or a proved checker rule before validation; full reference ATP remains research/debug only. Neither is mandatory for initial validation.

[FOL-04/v1](../formal/fol/evidence.md) (#7) supplies the draft replay/RUP
relations, exact evidence binding, hand-reasoned malformed/wrong-context
examples and nine open soundness targets. Independent checking implementation,
codec/refinement and mechanical proofs remain #25 work; FOL-to-CNF composition
is an explicit unproved contract. The upstream language/tool pin is unchanged;
PERF-D07 is a separately pinned owner direction. No claim of executed evidence,
production validity or completed soundness proof follows from this delivery.

#26 follows #15/#18/#19/#20/#25 and the substantive Tracer/Checker proof requirement transferred from #24 to #56, and composes conditional translation validation with separately established validity of actual production obligations (checked evidence or a Kernel guarantee). Report reference/input soundness, P-to-R sufficiency, and production validity separately. Conditional translation demonstrations may precede production-validity assurance and #15, with exact assumptions; validation alone implies no Kernel acceptance, source validity or original theorem proof. Strict source-level/end-to-end claims require all components and remain blocked if source fidelity or production validity is missing.

Do not treat a drafted prerequisite as mechanically proved. A dependent draft can proceed only against a reviewed stable interface when its acceptance criteria do not require a missing proof or runtime. Explicitly record blocked execution or verification; never close an issue by waiving required acceptance criteria. Recheck issue state and shared-file ownership before dispatch.

## First local dispatch

After bootstrap review/merge, assign #2. Record the exact reviewed upstream commit, chapter/grammar correspondence, a small initial fragment, capability status and unknowns. Do not implement Tracer or change upstream in this task. Submit a PR referencing #2 with actual checks and blockers.

[SRC-07/v1](../formal/source/algorithms.md) (#21) supplies a bounded resolved
Algorithm-block draft with independent steps, VC generation/coverage targets
and partial/total sufficiency statements. Authored-source acceptance,
source-to-block authentication, semantic execution and proofs remain separate
blocked/deferred milestones. #22 must preserve its complete reference and
prerequisite coverage; #23/#24 retain sufficiency/refinement proofs. This does
not expand S0 or waive source parsing and library/runtime gates.

[TR-06/v1](../tracer/algorithm-obligations.md) (#22) supplies drafted
initialized scalar-block generation and conservative identity-partition
comparison using #19. Five draft regression Algorithms / 34 case groups remain
unexecuted; the full #21 fixtures/expectations are unchanged. Actual complete
production export, authentic source/static/direct bindings, executable library
bindings/runtime/codec and #23/#24 proofs remain separate gates. No acceptance
criterion is waived or issue closed by this implementation handoff. Shared
continuations, DAGs/caching and incremental generation await measured real
cases and exact refinement/provenance/invalidation contracts; no new dispatch
dependency is introduced.

[ASSURE-03/v1](../checker/README.md) (#25) adds draft RUP-first replay and exact encoding Algorithms, six additional open logical/composition targets and five unexecuted regression entry Algorithms. The reviewed FOL-04 relations, nine original targets and 52 groups remain intact. Syntax/binding/runtime/codec/authentication and normal-return refinement remain blocked or open; this handoff does not waive acceptance criteria or establish production Kernel soundness. No #19 bridge dependency is added; #26 must retain separate production evidence/correspondence and admission/coverage gates.

[ASSURE-02/v1](../tracer/refinement.md) (#24) now exposes exact normal-success
payload/refinement contracts across TR-03–06 and develops staged Checker
transfer with open helpers and two draft derivations. Independent judgments,
implementation refinement, runtime/codec and faithful source-to-AST (#15)
remain separate. All contracts/proofs remain unaccepted; quantified-header
and predicate syntax, library/proof and runtime/export blockers are recorded
in the [self-review](../tracer/refinement-review.md). This draft handoff
completes no proof milestone and introduces no new dispatch dependency.
Proof work continues in #56 against that reviewed baseline. Its
[current capability check](../tracer/proof-continuation-review.md) records
syntax and prerequisite blockers, not a repeated draft-contract milestone.

[TR-02/P0](../formal/source/parsing.md) (#15) adds the recorded certificate-first
route decision, bounded Algorithm checker, positive/negative hand certificates
and real parser/adapter observation controls. Implementation drafting does not
complete the source-fidelity milestone: specification adequacy, checking
refinement, soundness, certificate/producer completeness and general HOST-01
correspondence remain open. Independent route review follows the branch push;
no semantic implementation or runtime dependency is added.
