# Translation validation: TR-05/v1

Issue [#19](https://github.com/aabaa/mizar-evo-formal/issues/19) adds a
**draft pure Mizar-evo Algorithm Checker**, with independent mathematical
judgments and three-layer parser-free tests. No Checker invocation, genuine
production comparison or proof has executed. [Self-review](validation-review.md)
records the exact checks and blockers. Implementation delivery and mechanical
verification remain separate milestones.

The target remains **`B |= All(P) -> All(R)`**, using correctly closed complete
sequents. A `Validated` result is conditional translation sufficiency, not
validity of P/R, production Kernel acceptance, source validity or a proof of
the original theorem. Differential agreement and ATP UNSAT establish none of
these claims. Reference sufficiency is #23; Checker soundness/refinement is
#24 relative to #6/#23; production validity is the separate #7/#25 track,
composed in #26. Faithful source parsing additionally requires #15.

## Authority and supported profile

Specification/tool pin remains
**`22d63fd0673b9b00e589ef4c363f67ca350277ec`** ([Issue #2](../docs/upstream-spec.md)).
The mathematical `tv_v1` tag denotes exactly this profile: INIT-02/v1 S0,
SRC-01/v1.1, SRC-02/v2 with E1 overlay
`f3cf0b613403c4643128dae491b25c4313d18b40`, LIB-01/v1, FOL-01/02/03 v1,
SRC-03/04/06 v1 and TR-03/04 v1. D2 remains owner-decided at
`589d2b234e858744c419ffa152bf45c3a57c0aa9`; conditional definitions remain
unsupported. This tag specifies a mathematical contract, not a selected wire
encoding or additional language syntax. Mixed/unknown contracts refuse.

Independent authorities are [Chapter 14 §§14.7.3–14.7.5][formulas] for classical
connectives and guarded quantification, [Chapter 16 §§16.3.3/16.4/16.5][proofs]
for skeleton, full lexical scope and selected justification premises, and
[Chapter 20 §§20.1–20.2/20.9/20.13][algorithm] for local state, normal returns,
partial correctness and runtime failures. The independent [FOL semantics](../formal/fol/semantics.md),
[SRC-06 sequents/origins/stages](../formal/source/translation.md) and
[corrected TEST-01 layers](../tests/corpus/layers.md) supply comparison
judgments and manually reasoned expectations. Production verdicts are not an
oracle. No source syntax, definition semantics or supported fragment changes.

v1 supports **identity alignment only**: one common terminal signature, exact
stage schedule, source event IDs, complete declaration/FOL-symbol identities,
free IDs/binder occurrences and shared assignment. Selected premise sets may
differ; full lexical contexts cannot. Every introduction/prerequisite row is
retained. Identical staged extensions are checked by SRC-06, including old
introduction goals, frozen declaration snapshots/static gates and edge support.
No defining axiom or pending goal is added to unconditional B. Closed older
rows embed into the common terminal signature without changing their meaning;
this embedding/refinement remains an open #24 obligation.

Nonidentity signature/free-ID maps, auxiliary/Skolem symbols, different
extension schedules, model restrictions and unsupported transformations return
`Unsupported`. v1 has no split/merge rule: changed row inventories refuse.
Double-negation elimination and deeper rewrites are also outside its rule set.
This conservative procedure is incomplete; general FOL implication is
undecidable and no speedup is promised.

## Pure comparison interface and adaptation

[formal/validation.miz](../formal/validation.miz) defines finite input records;
[validation.miz](validation.miz) implements the Checker. The existing
[host envelope](../host/boundary.md) transports opaque payload bytes unchanged.
No host semantics, actual exporter, runtime/codec or new endpoint is supplied.
A suitable actual export is still unavailable (H2). These are the semantic
requirements for a future lossless adapter **inside Mizar-evo**, not a claim
that the production processor already emits this schema.

| Record | Exact retained data |
| --- | --- |
| `TvBinding` | Contract; complete immutable source/request bytes; dependency/core artifact/revision bytes; reference implementation revision; processor and exporter revisions; explicitly identified pre/post-transformation export boundary; actual export bytes; Checker/runtime/codec identities. Nonempty byte records also encode genuinely empty dependency/bundle inputs. |
| `TvBundle` | `TrOriginData` with every signature, lexical allocation/context, premise origin, side-direct use, extension and provenance; complete row and closed-sequent graphs; exact nonrepeating row enumeration; complete symbol-to-declaration and free-ID-to-binder maps; shared assignment identity. No accepted bit. |
| `TvRequest` | Binding, profile, entire independent input, actual #17 reference output, reference bundle and adapted complete P. Neither side supplies missing fields for the other. |
| S0 profile `0` | Input is the exact `trc_s0_stamp`; output is the full `TrcReference`. Replay `trc_translate_s0` with its authenticated independent inputs and compare the whole output exactly. Reference bundle fields must match that output. |
| Resolved profile `1` | Input is `TvResolvedInput(F,V,registrations,positions,enumerations,failed)`; output is #17's exact `(F,O,Q,order)`. Replay `trc_resolved_obligations` from that input, checking exact equality and association. This retains TypVocabulary, declaration positions, own registration/definition goal events and signature stages even for registration-only comparisons. |

Generation replay checks correspondence/completeness against the independent
input; it does not prove R or replay production certificates. Identity maps and
assignment are retained alongside the result and must be independently
justified. Vocabulary entries, fresh declaration identities and S0 binder origins are also checked directly against the retained independent inputs. Their completeness is checked over the entire terminal signature
and all allocated IDs in full event contexts. All map keys and opaque origins
are preserved, with injectivity; v1 conservatively excludes aliasing identities.
No spelling, production FOL, row order or equal formula bytes reconstructs a
missing source identity. Missing resolved input/vocabulary or changed own
event/declaration position blocks even when displayed formulas agree.

`tv_check(C, expected, authenticated)` compares the whole binding to a frozen
`expected` supplied independently by the consumer, checks the version/byte
carriers, and requires exact external `tv_request_stamp(C)` membership plus the
#17 input authentication stamp. `R.origins.request_identity` must equal the
bound complete source request. Every request/result retains all input bytes
and revisions; changing a field requires a distinct request and matching
external premise. The result echoes the **whole binding** and, on success,
the complete row-pair basis.

**Authentication is an explicit external trust premise, not membership magic.**
It must establish exact supported input/specification/interface association,
independent source/core/import/guard origins and interpretations, complete
actual verification-boundary export, lossless representation adaptation and
identity/assignment/context correspondence. It does **not** assert any pending
sequent's truth. Neither production, an ATP, the host nor a caller-supplied
boolean can create it. There is no authenticated producer/consumer or decoder
at this pin; actual invocations are blocked. Fixture sets merely stipulate
these hypotheses and never manufacture receipts. Future integration must
validate this premise rather than trust a serialized `authenticated` array.

A concrete export adapter must preserve every constructor (including binder
depth and equality), exact premise/guard multiplicity/origins, shared free IDs,
full context, raw source/event/stage provenance and complete prerequisite
inventory. Any unknown/lost field, transformation, alias, or partial export
must refuse. Reuse of the independent FOL carrier is representation conversion,
not endorsement of production interpretation. An exporter acceptance/status
bit is not part of any semantic gate. Until a suitable export exists, raw
production-to-carrier conversion and fidelity checks remain explicitly blocked;
no fabricated P or compiler-to-reference translation is supplied.

## Three gates and checked rules

1. **L — logical rules:** `tv_rule` checks well-formedness under one G, a
   closed B, `A_P ⊆ A_R ∪ B`, and either `goal_P = goal_R` or one immediate
   conjunction projection `goal_P = goal_R & q` / `q & goal_R`. Structural
   identity comes first. Locally nameless binding makes bound-name alpha
   equivalence literal identity; it never renames free occurrence IDs.
2. **A — bundle admission:** each bundle separately passes
   `tr_staged_reference` and `tr_bundle`, including complete correctly closed
   implications with one assignment, exact origin witnesses, stage support and
   strictly earlier transitively closed prerequisites. Row order enumerates
   the entire domain exactly once. Both sides then match exact request,
   stage/background/context/provenance/side/extension/identity/assignment
   metadata and per-row allocation, support and owned origin. Premise witness
   sets may differ only if each side independently justifies its own selection.
   External association/completeness premises and generation replay precede
   any integrated result. A tautology or valid L rule cannot repair A.
3. **I — integrated validation:** require A, the same complete independently
   derived row domain on both sides, successful L checks for every row and a
   checked `tv_basis` graph over that **entire** domain. Permutation is harmless;
   missing/additional rows, prerequisites, group members or introduction side
   goals refuse. No positional or final-goal-only matching.

The rule argument is independent of production: in any B-model and the same
assignment satisfying R's premises, every selected P premise follows from
R's premises or B. P's closed implication then yields its goal, and identity
or conjunction elimination yields R's goal. Close the **whole implication**
under all allocated variables; never close premises/goals independently.
Finite conjunction of all such implications gives the required P→R direction.
R's full lexical C may contain h while P selects fewer premises: C stays
identical. The [V07/V15 counterparts](../tests/corpus/layers.md#bounded-admissible-counterparts-and-witnesses)
explain the distinct origin and free-ID hypotheses. No truth/proof of an
individual pending obligation is needed to check this relation.

Four [open theorem targets](../formal/validation_lemmas.miz) state goal-rule
soundness, whole-sequent rule soundness, complete-basis sufficiency and
conditional composition with separately valid P. Algorithm refinement,
termination/determinism (including set iteration), normal-return/basis
correspondence, reference-generation association, authentication/identity
transport and signature embedding remain #24 obligations. Mathematical
predicates and `means` functions still need executable library bindings; an
`ensures` clause and syntax check prove none of these targets.

## Outcomes, bridge attempts and execution boundary

`tv_result(tag,binding,detail)` is a semantic result, never an ATP/OS status.

| Outcome | Meaning in v1 |
| --- | --- |
| `Validated` (`0`) | All gates completed, with exact complete row-pair basis. Sufficiency is conditional on open soundness/refinement and input/authentication assumptions. |
| `NotValidated` (`1`) | Bundle/coverage/alignment or supported rule check refused. It is not a logical counterexample; no exhaustive entailment search is claimed. |
| `Unsupported` (`2`) | Unknown profile or nonidentity signature/symbol/free-ID alignment. No model correspondence is guessed. |
| `Blocked` (`3`) | Missing/mismatched binding/authentication or independent reference-input/output association. |

There is **no ATP input, invocation, TPTP serializer or bridge evidence route**
in v1. The structural route remains available. V27 unknown/unsupported/timeout/
error and unchecked UNSAT observations give **zero bridge credit** and cannot
alter its completed result. A separate inconclusive bridge does not cancel an
independently completed admissible structural check. With no complete successful
basis there is no Validated result. This does not make optional ATP mandatory.
V28 process crash/global resource cutoff/truncated payload instead gives the
existing host `failed`/`incomplete`/`protocol-error` observation with no complete
semantic result. A crash or timeout cannot be manufactured as a normally
returned Checker refusal or successful validation. No scheduler/search engine
or new process infrastructure is introduced.

[Tests and corpus mapping](../tests/tracer/validation.md) keep L/A/I expectations
explicit and leave all semantic execution deferred. H1 (runtime/library
bindings/lossless codec), H2 (genuine complete export), authentication and
proof blockers remain those already reported by #17/#18/#20. No upstream
Mizar-evo change, runtime substitute or silent pin update is made.

[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
