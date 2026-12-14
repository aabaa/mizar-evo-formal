# Translation validation: TR-05/v1

Issue [#19](https://github.com/aabaa/mizar-evo-formal/issues/19) specifies a
pure Mizar-evo Algorithm Checker with independent mathematical judgments and
three-layer parser-free tests. See the [README progress record](../README.md#reference-generation-and-comparison)
for implementation and execution status and the [self-review](validation-review.md)
for the checks and blockers recorded for #19. Implementation delivery and
mechanical verification are separate milestones.

The target remains **`B |= All(P) -> All(R)`**, using correctly closed complete
sequents. A `Validated` result is conditional translation sufficiency, not
validity of P/R, production Kernel acceptance, source validity or a proof of
the original theorem. Differential agreement and ATP UNSAT establish none of
these claims. #23 owns reference sufficiency. [#56 carries forward the proof
criteria from #24](../README.md#proofs-and-evidence) for Checker soundness
and refinement relative to #6/#23. Production validity belongs to the separate
#7/#25 track, composed in #26. Faithful source parsing additionally requires #15.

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
rows must embed into the common terminal signature without changing their
meaning. #56 owns the embedding and closure proofs below. The
terminal statements alone do not supply SRC-06 stage-local validity.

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
Actual production comparison requires a [genuine complete export and runtime codec](../README.md#transport-parsing-and-tests).
The requirements below govern lossless semantic adaptation **inside Mizar-evo**.
They do not assume that production already emits this schema.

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
bound complete source request. The request and its required external result
association retain all input bytes and revisions; changing a field requires a distinct request and matching
external premise. The result echoes the **whole binding** and, on success,
the complete row-pair basis. This echo alone does not identify the entire C;
the immutable external association below is mandatory before consumption.

**Authentication is an explicit external trust premise, not membership magic.**
It must establish exact supported input/specification/interface association,
independent source/core/import/guard origins and interpretations, complete
actual verification-boundary export, lossless representation adaptation and
identity/assignment/context correspondence. It does **not** assert any pending
sequent's truth. Neither production, an ATP, the host nor a caller-supplied
boolean can create it. Actual invocation requires an authenticated producer,
consumer and decoder. Fixture sets merely stipulate these hypotheses and
never manufacture receipts. Future integration must
validate this premise rather than trust a serialized `authenticated` array.

### Exact consumer association (owner N2)

v1 chooses an **immutable external request/result association**, with no change
to `tv_result` and no repeated copying of C into every return. Before using
any returned result, the consumer must establish exact association of:

- the full immutable C, including both complete bundles and all metadata,
  independent input/output, original background and stage/alignment data,
  symbol/free identities, contexts, assignment and every revision;
- the independently frozen `expected` binding, equal to C.binding;
- the exact complete request bytes faithfully encoding that C and the exact
  returned bytes faithfully decoded as this result, with no truncation,
  substitution or reuse from another invocation;
- the actual invoking Checker implementation, runtime and lossless codec,
  matching `C.binding.checker_runtime_codec`, and its normal return.

`tv_association_stamp(C, expected, returned_bytes, invoking)` specifies the
exact mathematical identity of that association. A consumer may use membership
only in an independently justified immutable association record; a caller's
set/flag, mathematical stamp or content ID is **not authentication**. Faithful
request encoding and byte-to-result correspondence remain explicit premises;
this identity does not implement them. The decoded binding must equal expected,
and a successful decoded basis must correspond to this whole C under checked
normal-return refinement. Matching TvBinding or even every returned row pair
is insufficient: any change to C forbids reuse. The drafted mismatch controls
retain identical bindings/bundles/basis candidates while changing independent
input, and separately change returned bytes and invoking identity.

This specializes [TR-01's exact transport binding](../host/boundary.md#small-wire-envelope).
No hash, ABI, serialization, receipt producer, runtime or persistent cache is
selected. #56/#26 must retain this association, faithful encoding/decoding and
normal-return correspondence as explicit premises until checked.

A concrete export adapter must preserve every constructor (including binder
depth and equality), exact premise/guard multiplicity/origins, shared free IDs,
full context, raw source/event/stage provenance and complete prerequisite
inventory. Any unknown/lost field, transformation, alias, or partial export
must refuse. Reuse of the independent FOL carrier is representation conversion,
not endorsement of production interpretation. An exporter acceptance/status
bit is not part of any semantic gate. Without a suitable export, block raw
production-to-carrier conversion and fidelity checks. Never fabricate P or
supply a compiler-to-reference translation.

## Three gates and checked rules

1. **L — logical rules:** `tv_rule` checks well-formedness under one G, a
   closed B, `A_P ⊆ A_R ∪ B`, and either `goal_P = goal_R` or one immediate
   conjunction projection `goal_P = goal_R & q` / `q & goal_R`. Structural
   identity comes first. Locally nameless binding makes bound-name alpha
   equivalence literal identity; it never renames free occurrence IDs.
2. **A — bundle admission:** each bundle separately passes
   `tr_staged_reference` and `tr_bundle`, plus closed-theory well-formedness
   of the original B at **stage 0 and the terminal signature**, including
   complete correctly closed implications with one assignment, exact origin witnesses, stage support and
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

The [nine original #19 targets](../formal/validation_lemmas.miz) retain the four
terminal/goal/local results and add four stage-support targets plus
`TvBasisStageValidityTransfer`:

`tv_basis(S,P,R,U,W) & tr_stage_validity(P.origins,P.rows)`
`implies tr_stage_validity(R.origins,R.rows)`.

The original `TvBasisSufficient` and `TvBasisConditionalComposition` remain
conditional **terminal common-signature** results. They do not establish the
staged premise of SRC-06 `TrStagedObligationsSuffice`.

### Stage-local hand argument (B1; not a proof)

Fix a required row i. Alignment supplies the identical signature S_i, exact
allocation G/full lexical C/shared assignment, row identity/support and
extension schedule on both sides. Each side's origin ledger supplies its own
old-stage well-formed selected premises and goal, with independently licensed
origins; equal formulas cannot supply missing origins. Original B is a closed
theory in S_0 by strengthened `tv_bundle`, even for an empty row domain.

`TvStageEmbedding` states forward well-formedness along the monotone fresh
schedule with a natural event count and a complete functional signature graph,
preserving old symbols/arities. These hypotheses come from the admitted ledger;
a bare schedule alone is insufficient. Together with the licensed edge's
closed axiom in S_(e+1), it gives `TvStageBackgroundWellFormed`: B_i is a closed
theory in S_i, comprising B plus **only e < i** extension axioms, and B subset
B_i. Licensing here checks introduction/static/support contracts, not truth of
pending introduction goals or an unconditional definition release. Semantic
reduct preservation requires [`DefOldFormulaPreserved`](../README.md#source-judgments).
No old-stage validity follows from terminal validity without a proved coverage/
model-expansion argument, which this argument does not use.

Recover the same local rule directly in S_i under B_i
(`TvBasisStageLocalRules`). Premise inclusion A_P subset A_R union B is
syntactic and hence also holds with B_i. Goal identity/immediate conjunction
projection is unchanged, and both rows are already well formed at S_i. For
any S_i model of B_i and the same assignment satisfying A_R, all A_P hold.
The separately assumed **stage-local P validity** yields p; identity/projection
yields r. `TvStageSequentClosure` retains the exact whole-implication closure
witnesses at the row and terminal stages; `TrSequentClosureCorrect` and
`TvLocalRuleSound` then give B_i |= close_G(A_R -> r). No premise or goal is
closed separately, and no assignment is changed. Complete same-ID coverage
supplies this for every R row, which is precisely `tr_stage_validity`.

An introduction row has no access to its own or a later edge axiom. The
mixed resolved fixture retains its well-formed staged positive; adding its
later fresh-symbol sentence to initial B refuses, as does citing that future
axiom at an introduction event. [Stage regression expectations](../tests/tracer/validation.md#stage-local-transfer-expectations)
also distinguish stage-local transfer from an unsupported terminal-to-old
inference. No generator terminal-claim expansion or theorem prover is added.
The [#23/#56/#26 proof and composition requirements](../docs/roadmap.md#assurance-and-composition)
retain authenticated static/core inputs, separate production stage validity
and the licensed SRC-06 model path.

#56 covers Algorithm refinement, termination and determinism (including set
iteration), normal-return/basis correspondence, reference-generation association,
authentication/identity transport, exact external request/result association
and signature embedding. Mathematical predicates and `means` functions need
executable library bindings. An `ensures` clause and syntax check prove none
of these targets.

## Repeated-check measurement follow-up (owner N1)

Keep the conservative baseline. Replay reference generation, check admission
on both sides, verify alignment and check every local row. Then recheck the
mathematical predicates at the final basis gate.

With a genuine runtime and complete production export, measure reference
generation/replay, admission/coverage, local comparisons and the final basis
separately. Include graph/set/map lookup and structural formula equality.
For cold, warm and incremental runs, record wall time, allocations and memory
as row, formula and dependency counts increase. This protocol sets no
performance target and makes no benchmark claim.
See the [TR-05 progress record](../README.md#reference-generation-and-comparison)
for current measurement status.

Under the [refinement contract drafted in #24](refinement.md), later candidates include
reusable checked immutable reference/bundle/basis data, indexing, formula
sharing/interning and dependency-scoped incremental validation. Before removing
any check, prove reuse/refinement and exact identity/invalidation across all
inputs, stages, contexts, assignments, revisions and request/result association.
No trusted success flags, unchecked caches, repeated proof search or new
dispatch gate is licensed. No caches/indexes or additional queue are added in
this round.

## Outcomes, bridge attempts and execution boundary

`tv_result(tag,binding,detail)` is a semantic result, never an ATP/OS status.

| Outcome | Meaning in v1 |
| --- | --- |
| `Validated` (`0`) | All gates completed, with exact complete row-pair basis. Sufficiency is conditional on [soundness and refinement](../README.md#proofs-and-evidence) and input/authentication assumptions. |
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
explicit. #17/#18/#20 distinguish H1 (runtime/library bindings/lossless
codec) from H2 (genuine complete export). Actual production comparison
requires both, along with authentication. Proof obligations remain separate. No upstream
Mizar-evo change, runtime substitute or silent pin update is made.

[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
