# Development order

GitHub Issues and PRs govern dependencies and completion. This guide gives
the development order. Use the [README progress record](../README.md#current-status)
for delivered work, actual checks, open obligations and blockers.

## Dispatch

Read the [README](../README.md), [architecture](architecture.md) and this
roadmap in full before starting, as required by [AGENTS.md](../AGENTS.md).
A dispatch summary can link the unit's design rules, prerequisites, open
obligations and pinned specification using the headings here and in the
[progress record](../README.md#current-status). When reading in sections,
cover all three documents. The summary supplements them.

Do not treat a drafted prerequisite as mechanically proved. A dependent draft can proceed only against a reviewed stable interface when its acceptance criteria do not require a missing proof or runtime. Explicitly record blocked execution or verification; never close an issue by waiving required acceptance criteria. Recheck issue state and shared-file ownership before dispatch.

## Foundation and source work

After #1, perform #2 first: pin the upstream specification and inventory supported fragments. Its [reviewed pin](upstream-spec.md), [INIT-02/v1 matrix](supported-fragments.md) and [owner findings](parser-boundary.md) record the scope and limitations; GitHub issue state remains authoritative for completion.

After #2, #3 (library/capability probes) and #4 (FOL syntax) can proceed independently. For one spare local slot, prefer #4 then #5 and #6 if the upstream runtime is unavailable. #3 can still draft definitions and probe available routes. #8 can start after #4, alongside #5. #9 follows #8; #10 waits for #2/#3/#4/#8. #7 follows #5/#6. These are opportunities, not instructions to run multiple agents on the same slot. Owner review and merge of the revised #3 interface in PR #30 (`d5e9407`) satisfied the earlier #5 hold. [FOL-02/v1](../formal/fol/binding.md) depends on that reviewed interface. See [foundations and logic](../README.md#foundations-and-logic) for mechanical and proof status.

Next, #11 follows #6/#9, #12 follows #6/#9/#11, and #14 follows #5/#6/#8/#9/#11/#12. #13 extends the formal fragment after #11/#12 and is not a prerequisite for the initial #14 fragment.

Retain the pin and unsupported boundaries when extending [SRC-05](../formal/source/elaboration.md). Its bounded families do not imply general reduction or full Chapter 18/19 support. See [source judgments](../README.md#source-judgments).

## Reference generation and comparison

#16 follows #8/#9/#11/#12 using hand-authored unresolved ASTs. #17 follows #14/#16. #14/#17 retain independent reference semantics and generation. Preserve separate term/citation identities and same-role rules under the E1 overlay. See the [Tracer and Checker entries](../README.md#reference-generation-and-comparison) for the exact revision and implementation limits.

Primary comparison route: #18 after #10 owns thin host transport, the syntax-only parser adapter and actual production FOL export integration only. #19 follows #17/#18 and owns the production comparison interface, semantic adaptation and separate pure Algorithm Translation Checker. Start with structural/alpha identity and exact context matching; add justified local rules/certificates and split/merge coverage only as needed. Check B |= All(P) -> All(R), with justified signature/background/context alignment, correctly closed sequents, complete coverage and all prerequisites. Production export is untrusted. General FOL implication is undecidable; no complete prover or guaranteed speedup is promised. Missing export/runtime/codec is an explicit blocker, not a host semantic fallback.

#20 follows #2/#8/#10: grow parser-free reference and paired P/R fixtures first, including direction, coverage, extra-premise, guard, scope and cyclic-prerequisite negatives; activate actual source/export fixtures as #18/#19 become available. Defer #15 (source-to-AST assurance, P2) until after the AST-first route is established; its hard prerequisites remain #3/#8/#10, and it is not a prerequisite of #16/#17 or parser-free comparison designs.

See [transport, parsing and tests](../README.md#transport-parsing-and-tests) for available checks and the [#15 route decision](parsing-route.md) for the bounded certificate approach.

## Assurance and composition

#21 follows #6/#14. #22 follows #17/#21. These extend reference semantics and
VC generation to Algorithm blocks without expanding S0. Preserve #21's
complete reference and prerequisite coverage. #22 reuses #19 for matching
partitions. Shared continuations, DAGs, caching and incremental generation
await measured real cases and exact refinement, provenance and invalidation
contracts. See [Algorithm obligations](../README.md#algorithm-obligations).

#23 follows #14/#21 and owns reference obligation sufficiency and conditional
composition. #56 succeeds #24 after #17/#19/#22/#23 and retains Tracer
refinement and Checker soundness, including every accepted rule, mapping,
closure and coverage. Stage declarative S0 proofs before Algorithm VCs
without waiving the final prerequisites. The #24 contracts and #37 plan
reuse #23's targets and obligations. The [#37 proof plan](../formal/proof-plan.md)
starts with finite-data lemmas (#39) for registration closure (#40).
Mathematical proof dependencies add no dispatch gates.

Kernel/evidence assurance is separate: #7 defines the evidence calculus, and #25 follows #7; ordinary structural translation validation does not require production certificate replay, an independent ATP pipeline or re-proving R. Optional ATP bridge search requires independently checked evidence or a proved checker rule before validation; full reference ATP remains research/debug only. Neither is mandatory for initial validation.

Preserve separate production evidence/correspondence and admission/coverage gates in #26. See [proofs and evidence](../README.md#proofs-and-evidence) for the #24 handoff, proof blockers and evidence implementation.

#26 follows #15/#18/#19/#20/#25 and the substantive Tracer/Checker proof requirement transferred from #24 to #56, and composes conditional translation validation with separately established validity of actual production obligations (checked evidence or a Kernel guarantee). Report reference/input soundness, P-to-R sufficiency, and production validity separately. Conditional translation demonstrations may precede production-validity assurance and #15, with exact assumptions; validation alone implies no Kernel acceptance, source validity or original theorem proof. Strict source-level/end-to-end claims require all components and remain blocked if source fidelity or production validity is missing.

## Migration and release

The [#60 migration and assurance design](migration-assurance.md) is a proposal.
[Predicate and chain work](migration-assurance.md#ordered-predicate-chains)
belongs to X-FORMAL. The [strict importing pilot](migration-assurance.md#strict-subsettrans-pilot)
requires only the features its actual sources and prerequisites use. The
[M1c scheduling proposal](migration-assurance.md#m1c-scheduling-proposal)
does not change existing dependencies or release gates. See [migration status](../README.md#migration).

[Owner R7's original-source connection design](original-connection-design.md)
proposes placement, dependency order, frozen-input custody, processor adoption
conditions and acceptance/rollback for PcAddDef, PcLengthDef and PcConcatDef.
It authorizes no source integration or pin change; those await owner decisions.

## First local dispatch

Historical bootstrap instructions for #2 follow.

After bootstrap review/merge, assign #2. Record the exact reviewed upstream commit, chapter/grammar correspondence, a small initial fragment, capability status and unknowns. Do not implement Tracer or change upstream in this task. Submit a PR referencing #2 with actual checks and blockers.
