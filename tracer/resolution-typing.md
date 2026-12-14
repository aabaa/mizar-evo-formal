# Reference resolution and typing: TR-03/v1

Issue [#16](https://github.com/aabaa/mizar-evo-formal/issues/16) builds on
merged #14 (`44e44836d982c21025acc755185f39754d1a663e`). See the
[TR-03 progress record](../README.md#reference-generation-and-comparison)
for the status of checks, execution and proofs. The [tests](../tests/tracer/README.md)
specify regression calls and parser-free traces. The [#16 review](resolution-typing-review.md) records
the original findings. The judgments are independent of host processing
and production output.

## Authority and revisions

The language/tool pin remains [`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md). Scope, guards and definitions follow the independent [SRC-02](../formal/source/environments.md), [SRC-03](../formal/source/types-registration.md), [SRC-04](../formal/source/definitions.md) and reviewed [SRC-06](../formal/source/translation.md) contracts. See [source judgments](../README.md#source-judgments) for their theorem and example obligations. In particular:

| Algorithm decision | Independent authority |
| --- | --- |
| Local state, branch/loop/return syntax; unordered finite-set iteration; computability distinct from mathematical existence | Pinned [Chapter 20 §§20.1–20.4, 20.9][algorithm], [§10.3][functors] |
| Exact byte slices and structural occurrence validation | SRC-01, pinned [Chapter 2][lexical], [A.14–A.16][grammar]; source correspondence is still an assumption |
| Lexical variable shadowing, no label shadowing, item/step visibility, explicit dependency/re-export interfaces | SRC-02 clause table; pinned Chapters 4/12/15/16 |
| Signed attributes, full guards, exact inhabitation keys and finite existing-term saturation | Pinned [§§3.3–3.5][types], [§§17.1, 17.3.4, 17.7][registrations] |
| Defining-module visibility for the five Algorithm files and their regression calls | Pinned [Chapter 12 §§12.3–12.6][modules]; ordinary imports do not implicitly re-export dependencies |
| Fresh unconditional unary predicate/functor and unparameterized mode definitions | Pinned Chapters 7/9/10; SRC-04 and corrected SRC-06 declaration/introduction/use boundaries |

**SRC-01/v1.1** corrects `src_slice` itself: both endpoints are natural, `0 <= l <= h <= n`, even when `B` is empty. Byte equality and length/addition remain unchanged. This is a bounded contract correction with the same carrier (`SrcInput.version=1`); it changes neither source grammar nor parser fidelity. A TR-03 caller must explicitly select v1.1; the old v1 name alone is insufficient to identify this strengthened contract.

**SRC-02/v2** applies the owner's E1 decision, selected at upstream task-contract revision [`f3cf0b613403c4643128dae491b25c4313d18b40`][e1]. That document is **planned**, not a revised normative specification/tool selection. This is an explicit owner-rule overlay on the unchanged language pin. `env_cross_role_conflict` is empty and is removed from `env_resolution`; same-role conflicts remain mandatory. Variables and proposition labels may share spelling, while term/citation lookup and identities remain separate. No current upstream resolution acceptance is claimed. This does not generalize to definition labels, aliases or other symbol families.

**TR-03/v1 profile:** `INIT-02/v1:S0`, `SRC-01/v1.1`, `SRC-02/v2`, `SRC-03/v1`, `SRC-04/v1`, reviewed `SRC-06/v1` at #14 head `3ca21a02cafba77616fcb725c9043cca6d485197`, `LIB-01/v1`, FOL-01/02/03 v1, and the explicit E1 overlay above. A #17 request decoder must bind this whole profile. External request decoding and migration are outside TR-03. See [#17 integration status](../README.md#reference-generation-and-comparison).

## Routines and data flow

| File | Implemented draft bodies | Mathematical boundary |
| --- | --- | --- |
| [values.miz](values.miz) | Finite subset scan and parallel graph reachability | Simple set-coded values; no host storage or choice oracle |
| [resolution.miz](resolution.miz) | Slice comparison, structural preflight, ancestry, declaration/scope-region tables, exact dependency/public export closure and unique role-directed resolution | `src_s0_input`, `env_environment`, `env_resolution`; `lib_ok(R)` is bindings only |
| [typing.miz](typing.miz) | S0 variable/parenthesis term and guard tables, exact full-type requirements, all finite rule instances, parallel consequence rounds, fatal conflict detection, evidence-qualified activation, inhabitation and type checks | `typ_step/closure`, `typ_activation`, `typ_inhabitation`, full guard inclusion |
| [prerequisites.miz](prerequisites.miz) | Exact row-wise transitive support checks, checked local registration-use table, all antecedent support combinations, provisional closure and completed-closure type queries | `tr_support`, `tr_registration_use`, `tr_propagation/conditional_fact`, `tr_type_use`; `trc_completed` specifies the refinement contract |
| [definitions.miz](definitions.miz) | Definition introduction/use witness validation at the frozen declaration snapshot | Reviewed `tr_definition_introduction/use`; FOL witness construction belongs to #17 |

Environment construction derives explicit accessible identities and source scope tables from supplied data. It does not fetch dependencies or assemble an implicit core. Dependency edges and public re-export edges are separate. Scope regions derive from child slots/order and ancestry, never postorder indices or span containment. Nearest lexical variables shadow outer variables; proposition-label collisions reject instead of selecting the nearest label. The theorem formula and proof are siblings. A module theorem label can collide with a local label, but its citation remains outside S0. Candidate sets deduplicate identities reached by several paths; multiple different providers never get an order-based winner.

The small subroutines return `lib_ok(payload)` or `lib_err(Pair(stage-tag,detail))`; Boolean subroutines use ordinals 0/1. `lib_ok` means only completion of the stated subtask. It is **not** `Generated`, an authenticated receipt, an accepted environment or an accepted theorem. Error payloads are internal witnesses, not the complete ordered TR-01 diagnostic protocol. Unordered scans can report different failing witnesses when several errors coexist; #17 must collect/order complete request diagnostics before exporting them. Successful binding graphs, fact sets and sets of alternative supports are extensional. See [TR-03 proof status](../README.md#reference-generation-and-comparison) for order independence. No `translate` entry point or successful whole-unit bundle is fabricated.

Preflight checks finite carrier/sequence shape, token partition and each token's independent bounded slice, row contracts, root and unique parents. Recovery and diagnostics reject before subset/resolution. `src_row`, `src_tokens`, S0 membership, environment-record validation, vocabulary/registration/state well-formedness and staged origin/introduction checks are used as **mathematical predicate gates**. They are not production calls or theorem-prover calls. Treating them as executable deciders requires finite-witness decision refinements and verified library bindings.

## Accepted versus conditional state

`trc_active` only filters an explicit external correctness-evidence premise `J` by visibility/import status and strict local item order. It never creates `J`. Authentication and correctness of that evidence remain external obligations. Ordinary closure receives only that active database. It preserves every radix/attribute antecedent, widens set to object, never infers a negative from absence, never instantiates an existential as a fact about an arbitrary term, and stops at a conflict-free fixed point or fatal conflict. Missing facts with unavailable relevant prerequisites return `Blocked`; a final type-error classification additionally assumes the caller's `complete=1` input is justified. Neither flag authorizes acceptance.

Provisional generation has a separate table `E: registration -> full support IDs` and facts `(fact, support IDs)`. Each local table entry binds its own earlier obligation, declaration identity, old signature, empty context, source provenance and exact transitive support using the reviewed staged-origin judgment. All selected prerequisites must be present, unfailed and earlier; self/future/circular or nontransitive ledgers block. Shape-correct arbitrary earlier IDs or a false premise without an origin do not license a table entry. Generated goals need not be proved or replayed for this path. Imported assumptions cannot enter through the local-obligation path: #17 must supply explicit authenticated import admissibility/origins, with no automatic import widening.

For `trc_support`, the checked subgraph has nodes `K = direct ∪ ⋃{L_d | d ∈ direct}`, where `L_d` is exactly the support recorded on row `d`. Every node in K must have an existing, correctly shaped finite row, be natural, unfailed and strictly earlier than the site; every `k ∈ L_d` must be strictly earlier than d. In addition to `L_d ⊆ K`, the helper checks the **exact** row for every such k and requires `L_k ⊆ L_d`. Thus supports `L_0={}`, `L_1={0}`, `L_2={1}`, direct `{0,2}` block even though their aggregate K contains 0. No omitted edge is silently added. This validates the relevant recorded subgraph, not origins, premises, signatures or unrelated ledger rows; full-ledger admissibility still belongs to `tr_staged_reference`.

Initial conditional seed facts must already be independently justified under the exact same context/assignment, with their complete support. That is a caller/authentication obligation, not established by a well-shaped pair or empty support. `trc_choices` enumerates every combination supplying **all** antecedents, unions their supports with the registration support, and retains alternative derivations. It never takes an intersection, drops a guard or chooses an arbitrary minimal support. Type checks combine the full guard support with exact normalized existence support at value introduction. An existential for a stronger/weaker attributed key does not substitute. Opposed conditional facts cause conservative `Blocked`, rather than a proof that the source is invalid. Conflict-complete conditional typing requires a separate argument. No provisional fact is written to `J`, unconditional background, exports or an accepted environment.

### Completed-closure input contract (B1, option B)

`trc_conditional_type(S,V,G,W,E,initial,facts,t,T,introducing)` now **requires** `trc_completed(S,V,G,W,E,initial,facts)`. It consumes a completed result and does not run closure again. `trc_conditional_step` specifies the exact parallel round: H contains precisely F plus **all** `(b,K)` satisfying reviewed `tr_propagation(S,V,G,W,E,F,b,K)`. `trc_completed` requires a finite sequence `D[0]=initial,…,D[last]=facts` of well-formed, conflict-free annotated states, each proper transition an exact round, and an exact final round `facts -> facts`. This ties every output fact and every alternative support to a derivation from the actual seed, while retaining every antecedent and consequence. A saturated set with unsupported extra facts does not qualify. `trc_conditional_closure` has the corresponding successful-result `ensures`. See [refinement status](../README.md#proofs-and-evidence). These are mathematical relations, not executable trace-checker infrastructure or proof receipts.

The **whole call-site precondition**, beyond this saturation predicate, is the following site-indexed relation. Let Ξ denote the immutable mathematical input tuple

`(F,U,O,failed,visible,P,ids,site,S,V,G,C,α,W,initial,E)`.

This tuple is mathematical indexing, not a prescribed runtime record or cache. F is the independently authenticated `TrOriginData`, including request/revision/provenance identity; G is the exact free allocation, C **all** active lexical assumptions/guards, and α the shared free-variable/lexical assignment identity. α binds the same symbolic assignment throughout, not a new concrete model or a request to prove pending obligations. Require the reviewed staged ledger, `tr_stage_signature(F,site,S)`, and `F.contexts[site]=(G,C)` at the applicable site. Authentication of this tuple and α is an external premise, not supplied by tuple membership.

Define `Seed(Ξ)` to require `trc_conditional_state(S,V,G,W,initial)` and, for **each** `(a,K) ∈ initial`, an independently justified origin for its exact signed formula p (`typ_fact_formula(a,p)`) under this G,C,α, with exactly K. In the local reviewed origin fragment this means witnesses tag,w with `tr_premise_origin(F,O,site,G,C,p,K,tag,w)`, including its full earlier-row support and context conditions. Background/import/static meanings and lexical inputs must already be authenticated independently; shape, an empty K or arbitrary earlier IDs do not establish Seed. All origin uses share α; neither separately closing premises nor changing their assignment is allowed.

Define `Checked(Ξ)` to require `tr_staged_reference(F,U,O,failed)`, `typ_database(S,V,keys(E))`, `trc_support_table(E)`, `fol_graph(ids,keys(E))`, and, for **every** exact row `r -> K` of E, `tr_registration_use(S,V,F,U,O,failed,visible,P,site,r,ids[r],K)`. These are precisely the local table's checked ownership/site/support obligations. Imported assumptions require the separate explicit admissibility/origin route; they cannot be fabricated as local rows. E is the complete table selected for this closure/query, not a different subset substituted after saturation.

For current query snapshot Ξq, define **`Eligible(Ξq,Ξ,facts)`** iff `Ξq=Ξ` component by component, Ξ is independently authenticated, `Seed(Ξ)`, `Checked(Ξ)`, and `trc_completed(S,V,G,W,E,initial,facts)`. This is the reusable mathematical input contract. Equality includes the request, site, signature/vocabulary, allocation, complete context, assignment identity, frozen term set, actual seed, checked table and ledger inputs. The exact-round witness is the mathematical successful saturation; an eventual runtime success must refine it. A freely fabricated completion flag, fixed-point membership alone, or matching fact bytes alone establishes neither completion nor Eligible.

**#17 call-site obligation:** establish Eligible before calling the query, using the same closure derivation/result and independently justified inputs. A successful closure can be reused for several t/T/introduction queries while Ξ is unchanged; no repeated saturation is required. Changed seed, table, site, scope, assumptions, assignment or other tuple component invalidates that reuse, even if the ground facts happen to match. An unsaturated/conflicting/incomplete or mismatched input is **ineligible**: the raw query promises no result outside `requires`; #17 must conservatively Block the dependent use instead of calling it or publishing an accepted environment. In particular, `set(t), A(t)` with supported `set & A -> not A` has no completed conflict-free witness; closure derives both polarities and returns `Blocked`. Query guard support and exact full-type inhabitation requirements remain unchanged. None of these mathematical witnesses accepts a pending goal or promotes conditional generation to proof acceptance.

Definition validation checks the exact immutable `TrDeclarationSite`, old signature, original provenance, own goal kinds/IDs, authenticated static stamp with exact direct dependencies, declaration-time parameter/result/mode-RHS inhabitation, introduction events before extension, and later visibility of the exact installed extension. A later registration cannot repair declaration-time typing. This routine validates an independently supplied completed staged witness; it does not construct an extension or check arbitrary FOL entailment. It never calls `def_admissible`, `def_release`, an ATP, production output or a semantic truth oracle. No accepted definition path exists until evidence authentication/checking is available.

Conditional definientia remain explicitly unsupported; source carriers cannot bypass S0 by supplying a resolved declaration. [D2][d2] is owner-decided: a future extension must reject a missing explicit `otherwise` before semantic publication, preserve residual guards and overlap agreement, and retain all prerequisites. No conditional syntax, default or new dispatch dependency is introduced.

## Termination and remaining gates

Informal arguments only: reachability strictly grows inside a finite module/node set; ordinary closure grows inside `W × signed-literals`; provisional closure grows inside that fact universe times the power set of the finite support-ID universe. All antecedent combinations are finite, although potentially exponential. No new term, variable matching or arbitrary FOL entailment is used. Resource exhaustion is incomplete runtime work, never fixed-point success. This reasoning licenses neither `terminating` promotion nor `by computation`.

Refinement requires existence, uniqueness and executable realizations of
helper functors (pair projections, maps, finite size and set union), computable
predicate gates and well-typed finite-set iteration. Prove scope and resolution,
closure and activation, support preservation, definition checking and termination.
Keep source, core, import and static authentication separate. #17 owns FOL
goal construction and request diagnostics, #18 runtime and codec, and #20
regression execution. See the [#23 and #56 proof responsibilities](../docs/roadmap.md#assurance-and-composition).
Drafting can proceed without these capabilities. Syntax checks waive no
requirements. Overloads, templates, parameterized registrations, general
matching, reductions, structures and enriched source definitions stay excluded.

[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[lexical]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/02.lexical_structure.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[e1]: https://github.com/aabaa/mizar-evo/blob/f3cf0b613403c4643128dae491b25c4313d18b40/doc/design/task_contracts/en/RESOLVE-VARIABLE-LABEL-NAMESPACE.md
[d2]: https://github.com/aabaa/mizar-evo/blob/589d2b234e858744c419ffa152bf45c3a57c0aa9/doc/design/task_contracts/en/DEF-OTHERWISE-REQUIRED.md
