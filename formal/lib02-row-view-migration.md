# LIB-02 Z5: staged read-only row-view migration

Report tag: **「12/20 第1回・Z5」**. Design only for
[Issue #38](https://github.com/aabaa/mizar-evo-formal/issues/38), following
the [2026-12-20 owner directive][z5] read in full before drafting.
**Implementation migration is held; #38 remains OPEN.** This document
elaborates the first slice of [PR #141's plan][prior-plan]; it neither
supersedes its evidence nor declares Z5 complete. Completion is a separate
owner judgment. No implementation or merge is part of this change.

## Authority and baseline

| Input | Fixed scope / revision |
| --- | --- |
| Formal baseline | `be568c223111c4fd6f8a8913d689d5f6ac1f0262`, tree `483f03a3013764e601133f32151d39c5d228cc62` |
| Branch | `work/38-z5-lib02-migration-plan-20261220`, from that baseline |
| Fragment | LIB-02 first candidate: read-only five-field view of SRC-06/v1 `tr_row`, used at TR-03/v1 `trc_support`'s row and parent-row checks |
| Formal specification / required processor source pin | `22d63fd0673b9b00e589ef4c363f67ca350277ec`, tree `66a834ce653e86ebf4b8a3555feba0e67c6519fb`, edition 2026; [pin policy](../docs/upstream-spec.md) |
| Prior LIB-02 report | PR #141 head `fee509036b0d310643de64676108157c2c7af695`, tree `8e790732c8ed618d6bb2dba8996d8f57673f6d1c`; [capability evidence][prior-evidence] and [owner review][review] |

Issue #38's dependencies #37 (proof-plan milestone) and #14 (independent
translation judgments) were read and confirmed closed on 2026-12-20.
Their closure supplies reviewed draft interfaces, not the missing proofs.
Reuse the [representation inventory](proof-plan-representations.md),
[translation judgments](source/translation.md) and
[refinement contracts](../tracer/refinement.md), whose proof continuation
belongs to #56. #38's existing acceptance criteria still require a reviewed
incremental plan **and** a supported slice migrated without semantic loss;
this design alone does not satisfy the latter.

The independent authority for the proposed record is pinned Chapter 5:
[§5.2 syntax][structures], [§5.5 constructors][constructors],
[§5.7 selectors][selectors] and [§5.8 logical encoding][encoding].
Constructor projections and extensionality on exact instances do not equate
a Structure aggregate with the old nested set pairs. There is no assumed
coercion, inheritance into `set`, public `exact_S` syntax, or certified codec.
The mathematical notation below specifies obligations; it is not proposed
Mizar-evo syntax or new formal definitions. The formal pin, TCB, axioms,
inference rules and acceptance criteria remain unchanged.

Z1–Z4 remain with their existing owners under the
[coordinated directive][coordination]. In particular, [Major-01][review]
identifies the Template diagnostic interval [229,230) as the return-type
`T`, not `[`. Its correction and the schema grammar ambiguity are separate
work. Z5 does not infer a Template cause from that interval, repeat those
probes, or require Template/schema support for this nonparameterized row.
Later processor results in the repository are comparison evidence, not
capability at the Formal pin or authorization to adopt a different pin.

## Candidate, readability and unchanged interfaces

The authoritative old constructor is
[TrRowDef](source/proof_obligations.miz):

```text
tr_row(G,A,p,K,o) = fol_pair(G,fol_pair(A,fol_pair(p,fol_pair(K,o))))
```

The candidate has exactly five set-valued fields, in that order:
`context = G`, `premises = A`, `goal = p`, `support = K`, `origin = o`.
Use an exact aggregate with no additional fields, properties, inheritance,
updates, nominal event wrappers or stronger semantic field types in this
slice. All five coordinates currently range over sets. Restricting support
to finite sets at decode, for example, would change the shape carrier and
the timing of existing rejection checks.

| Current expression / check | Intended reading after an exact decode |
| --- | --- |
| `trc_left(trc_right(trc_right(trc_right(row))))` | `view.support` for that same row |
| Reconstruct `row` from four nested pair projections and compare with `row` | Retain this comparison; use the proved decoding correspondence to relate it to the named fields |
| Repeat reconstruction for `parent`, with support `M` | Obtain a separate view of that exact parent; retain its independent reconstruction and `M` checks |

This is a proposed reduction in repeated projection text and opportunities
for coordinate mistakes, not measured readability or productivity. The
view is internal and read-only. The external ledger stays the identical
set graph, with the same keys and `tr_row` values. SRC-01 ASTs, TR-01
requests, #14 sequents/bundles, #19 comparisons, codecs, proofs and examples
keep their existing definitions and contracts until all applicable gates
below are met and a separate migration is authorized. Even then this slice
requires byte/code-compatible boundaries; a code-changing design needs
separate explicit versioning and review.

## Representation obligations

Write `P(a,b)` for `fol_pair(a,b)`, and let `C` be exactly
`{ tr_row(G,A,p,K,o) | G,A,p,K,o are sets }`. Let `V` denote exact instances
of the proposed five-field aggregate. `E : V -> C` is the proposed encoder;
`D` is a proposed partial decoder on arbitrary old set codes. These are
mathematical names only. Undefined decoding must have an explicit refusal
outcome and no successful view; no result encoding is selected here.
Here C and V are metalevel carriers, not asserted set-valued definitions.

The following obligations are required, not proved:

1. **Exact encoding.** For each five-tuple of sets, the aggregate with those
   fields exists in `V`, and its encoding equals the old `tr_row` **as a set
   value**, not merely up to isomorphism. Prove constructor/selector laws
   with their actual guards and existence/uniqueness obligations.
2. **Both round trips.** For every `v` in `V`, `D(E(v))` succeeds with `v`;
   for every `z` in `C`, `D(z)` succeeds and `E(D(z)) = z`. Establish unique
   decoded coordinates, including when coordinates coincide or are empty.
3. **Five-coordinate and equality agreement.** For `z = tr_row(G,A,p,K,o)`,
   decoding returns precisely `(G,A,p,K,o)`. For `v,w` in `V`, prove
   `v = w` iff all five corresponding fields agree iff `E(v) = E(w)`.
   Equivalently two old row codes are equal iff their five coordinates
   agree. Do not apply exact-instance extensionality to arbitrary descendants.
4. **Exact decode domain.** `D(z)` succeeds iff `z` belongs to `C`; outside
   `C` it refuses. A zero fallback from a projection or missing lookup is
   never a successful row witness. Prove both acceptance and rejection,
   rather than assuming input formation in the decoder contract.
5. **Reconstruction equivalence.** Define the old projected tuple of `z`
   by repeated `trc_left`/`trc_right`: `(left(z), left(right(z)),
   left(right(right(z))), trc_row_support(z), right(right(right(right(z)))))`.
   Prove `z in C` iff rebuilding `tr_row` from that tuple equals `z`;
   on success its five coordinates equal those of `D(z)`. In particular
   `D(z).support = trc_row_support(z)`. Apply this separately to the current
   row and to each parent row, not just to rows produced by the constructor.

The old projections in [values.miz](../tracer/values.miz) are total and
default to `fol_zero` on nonpairs. `trc_get` also defaults on absent or
ambiguous reads. These definitions explain why typing a projected value
does not establish reconstruction. Reuse pair injectivity and exact graph
lookup from [the existing foundation targets](foundation/collection_lemmas.miz);
their comparison-processor proofs are not proofs of this new correspondence
at the Formal pin. Required proof order is pair/projection laws, exact
aggregate laws, codec/domain/reconstruction laws, then operation refinement.

`C` is only a shape carrier. Decoding does not establish `tr_sequent`,
`tr_ledger`, `tr_origin_ledger`, `tr_staged_reference`, provenance
authentication, or valid premises. Preserve the exact allocation context,
guards, shared assignment, goal, pending prerequisite IDs and origin.
Also, the final origin is an arbitrary set: a pair-valued origin is legal.
A longer-looking tail is not automatically an invalid code. A changed
coordinate can be another formed code rather than malformed input.

## Preserve the complete support operation

The reference is the existing body of
[trc_support](../tracer/prerequisites.miz), together with independent
`TrSupportDef` and `TrLedgerDef` in
[proof_obligations.miz](source/proof_obligations.miz). Its interface has no
`requires` clause: refinement must cover its entry refusals on arbitrary
five set arguments, not add a well-formed-ledger precondition that removes
negative cases. It checks the relevant subgraph, not every unrelated row
or full staged admissibility.

For successful calls retain exactly
`K = direct union ⋃ { L_d | d in direct }`, where each `L_d` is the support
recorded on the exact row at `d`. Preserve `tr_support(O,direct,K)`,
`K subset U`, and, for every `d in K`, its naturalness, unfailed status and
strict `d in site` relation. For each `k in L_d`, retain strict `k in d`,
the exact parent row, and **`L_k subset L_d`**, as well as `L_d subset K`.
Aggregate closure alone is insufficient. No repair by recursively adding
omitted edges, discarding a failed dependency or choosing a smaller support.

The following branch order, conditions and exact old return expressions
are part of the preservation obligation. Here `L` and `M` are the old row
and parent support projections, respectively.

| Stage / condition, in existing order | Exact return |
| --- | --- |
| Entry: site not natural, U/failed/direct not finite, or `O` not a graph on U | `trc_error(trc_invalid, direct)` |
| First loop, `d in direct`: `d` absent from U | `trc_error(trc_blocked, d)` |
| First loop: projected `L` not finite | `trc_error(trc_invalid, d)` |
| Second loop, `d in K`: absent from U, failed, not natural, or not strictly before site | `trc_error(trc_blocked, d)` |
| Second loop: row fails reconstruction, or its `L` not finite | `trc_error(trc_invalid, d)` |
| Second loop: `trc_subset(L,K) <> fol_one` | `trc_error(trc_blocked, d)` |
| Parent loop, `k in L`: absent from U, failed, not natural, or not strictly before d | `trc_error(trc_blocked, k)` |
| Parent loop: parent fails reconstruction, or its `M` not finite | `trc_error(trc_invalid, k)` |
| Parent loop: `trc_subset(M,L) <> fol_one` | `trc_error(trc_blocked, d)` — the dependent row's ID |
| Every check succeeds | `lib_ok(K)` with that exact K |

Keep `lib_ok(K) = P(fol_two,K)` and
`trc_error(t,x) = lib_err(P(t,x))` with the existing tag constants and
payloads. Preserve every normal return's complete shape and value, not
only its leading tag or a narrow implication for the expected success.
No typed success shape proves the semantic support relation by itself.
Keep all regression failure-set IDs, including the six distinct checks
in `trc_test_support`, at their existing set values; no renumbering.

Crucially, the first loop reads support and builds K **before** checking
row reconstruction. A decoder prepass that rejects every malformed row
early can change which rejection and ID is returned. Obtain a view only
at the corresponding existing reconstruction point, and retain the
first-loop projections, finiteness checks and union behavior. Keep both
original reconstruction comparisons as executable checks even after
introducing named fields. Their removal is outside this first slice;
typed fields alone never authorize it. Decoder refusal at either site
must map to that site's existing `trc_invalid` result and detail, after
the preceding gates, without exposing a new external failure kind.

Pinned [§20.2.4][iteration] leaves set visitation order implementation-defined. State
and prove a two-way simulation with the same choices of next element and
the same primitive operations: each old return has an identical new
return and conversely. Thus the sets of possible complete results agree
on multiply invalid inputs, and a fixed runtime traversal retains the
same first failure ID. Do not sort, reorder, add a minimum-ID policy or
claim one unique failure witness where the old code permits several.
Successful K remains the exact extensional union for every traversal.
Preserve normal return and any relevant safety/termination obligations
under the same executable-binding assumptions; no new `terminating` claim.

## Stages and capability gates

All stages below are a dependency plan within #38, not a second task queue
or new acceptance gate for other issues. Mathematical drafting can proceed
without a runtime. Each mechanical or execution claim waits for the named
capability and evidence; an earlier syntax/intake refusal gives no verdict
on a later stage. No implementation is authorized by this document.

| Step / artifact | Capability it waits on | Verification required before advancing; current status |
| --- | --- | --- |
| 0. Freeze this design and review scope against the independent specification | No new runtime feature; owner/independent plan review | Compare all five fields, both reconstruction sites and the branch table with the fixed Formal sources and pinned §§5.5/5.7/5.8 and §20.2.4. Drafted here; independent review pending. |
| 1. Establish the minimal five-field view capability | At the Formal pin: clean syntax, distinct declarations, resolved imports, set-valued Structure constructor/selector types and their use as Algorithm arguments/results | Reuse PR #141's exact row input and Z4 controls. Record syntax, declaration/collection, linked reference/type checking, Core and proof stages separately, with exact inputs, full tool SHA/tree and diagnostics. Require constructor and all five selector checks, plus duplicate-field and incorrect-use refusals that actually reach their intended checks. Existing row probe stops at `algorithms.unsupported_source_types`; later capabilities are unestablished. Do not infer selector correctness or incorrectness from that early refusal. |
| 2. Draft, then prove the representation obligations above | Pair injectivity/projections including malformed fallback; aggregate existence/selector/extensionality laws on exact instances; ability to express and mechanically check guarded codec/domain statements at the Formal pin with complete imports | Write mathematical statements now; formal authoring waits on supported syntax rather than inventing it. Check both round trips, all five coordinates, code equality, exact decode domain and reconstruction equivalence. Record local and linked proof results separately by declaration ID and assumptions. The obligations are specified here only; no corresponding new formal proof has been checked. |
| 3. Establish executable encode/decode refinement | Checked set/Structure argument and result support; computable pair construction/projection/equality, formation decision and explicit decoder result representation; admitted runtime and lossless internal transport when execution is attempted | Check complete source types/imports and generated Core, then contract/refinement proofs against step 2. On the same frozen inputs, execute positive and malformed-code cases with actual output values and raw diagnostics. Check runtime/transport correspondence separately; syntactic typing and round-trip examples do not prove the universal codec laws. No encoder/decoder implementation or executable correspondence is available from this change. |
| 4. Prove row and parent support preservation before migration | Steps 1–3 as applicable; refined graph get, finite union/subset/membership and set iteration bindings; checking of loops, reconstruction/refusal and normal-return contracts | Prove the branch-by-branch simulation above, including arbitrary entry inputs, both malformed sites and all traversal choices. Reuse independent `tr_support` and existing #56 contracts; do not assume the whole ledger valid to hide refusals. Check exact K, tags/details, strict ordering, failed IDs and row-wise transitivity. Compare focused positive/negative cases only once the capability can reach these checks. Entire preservation proof remains open. |
| 5. Propose one small internal migration and coherent affected examples | Separate owner authorization for implementation; all required language/checker/codec/execution capabilities evidenced at the Formal pin, representation and operation preservation proved, and independent review of the exact candidate head | Change only the row/parent view use at the reviewed sites, retaining reconstruction. Recheck the affected contracts, original examples and exact external old codes with complete dependencies; document local versus linked checks and actual runtime results separately. If a capability is unavailable or a result differs, keep the old implementation and report the blocker in #38. This step is withheld; no callers, definitions, proofs or examples change now. |

For steps 1–5, verification records must identify the exact Formal head/tree,
fragment, specification/tool/library revisions, input bytes or deterministic
construction, commands, exit status, raw outputs, reached stage and blocker.
Do not select a Base/MML binding or new provider silently: shared mathematical
ownership and any compatible package pin require the existing review process.
An unavailable command/interface is a blocker to record, not an invented
checker invocation. Z4's main-versus-pin comparisons can explain a gap;
they cannot discharge the required pin gate. No other stable proof work,
including #39/#40/#56 or #12/#14/#16/#17/#19, waits on this migration.

## Focused future cases and proof dependencies

These are **planned** cases for the corresponding future stages. They are
not newly implemented tests or executed results. Derive expected judgments
from the independent definitions before comparing with a processor.

| Cases | Required reason / result |
| --- | --- |
| Any formed row, including all-empty/equal fields and pair-valued origin; vary each of five coordinates separately | Both round trips and exact coordinates/code equality; changing a coordinate need not cause shape rejection |
| `fol_zero` and a truncated outer pair such as `P(fol_zero,fol_zero)` | Outside C; refuse even if fallback projections yield five sets and finite empty support |
| Malformed current row and malformed parent, separately; preserve the earlier membership/failed/order gates | Reached reconstruction failure returns invalid with d for row, k for parent; do not hoist decode ahead of a blocking gate |
| Empty direct with all entry checks satisfied; unrelated malformed row | Exact `lib_ok(fol_zero)`; do not introduce whole-ledger validation |
| Non-natural site; nonfinite U/failed/direct; nongraph O; absent direct ID; nonfinite projected support | Exercise the distinct entry/first-loop branches, with the exact direct-set or ID detail in the table; mathematical nonfinite cases require no unavailable runtime representation |
| Missing/failed/nonnatural/current/future row or parent; self edge and cycle | Preserve blocked ID and strict `d in site` / `k in d`, including the parent-specific gate |
| Existing supports `L0={}`, `L1={0}`, `L2={1}`, direct `{0,2}`, site 3 | Exact `trc_error(trc_blocked,2)` in ordinal notation: K contains 0 but `L1` is not a subset of `L2`; do not repair it |
| Same fixture with `L2={0,1}` | Exact `lib_ok({0,1,2})`, with identical old code values |
| Several simultaneous failures and every relevant visitation choice | Same allowed full error values and first-failure detail for coupled traversal; no unwarranted unique error claim |

Reuse [trc_test_support](../tests/tracer/algorithms.miz), its
[hand trace](../tests/tracer/README.md#conditional-registrationtype-trace),
[SRC-06 fixtures](source/translation-fixtures.md) and existing
[result-shape controls](../tests/tracer/refinement.miz). Add only missing
row/parent/decode cases in a future authorized slice. Preserve their existing
IDs, expectations and evidence. The independent targets
`TrLedgerNoSelfDependency` and `TrSupportTransitive` in
[translation_lemmas.miz](source/translation_lemmas.miz) retain their exact
ledger hypotheses and meanings; the new view must not silently strengthen
them or claim to prove full staged sufficiency. Pair/graph helpers feed
codec proofs; codec and primitive refinement feed support simulation;
that simulation feeds the affected #56 caller proofs. No duplication or
reset of existing proof credit follows.

## Evidence, NO-RETEST and handoff

Reuse [PR #141's saved observations][prior-evidence], its
[owner review][review] and [audit evidence #63][audit] at their recorded
heads. The row probe's clean syntax/Algorithm collection and early source-type
refusal establish neither all-field typing nor codec, Core, contract proof or
execution. The object-only control's local type/Core success supplies none
of those row capabilities. Z1's record defect is a separately owned exception;
it does not invalidate unrelated existing evidence or justify a full rerun.
Keep raw and signed records untouched and append corrections/observations
in their existing issue/PR. Reuse Z4's same-input capability comparisons
when available; do not duplicate Z1–Z4 dispatches.

For a non-essential stoppage or record defect, existing evidence stands.
Record the exception and fix its cause separately. **Never rerun the full
set to repair such a record.** New capability work should name the changed
capability and the smallest affected cases that can newly reach its check.
Future migration review still needs its genuinely affected checks and
independent audit under [CONTRIBUTING](../CONTRIBUTING.md#independent-audits);
author inspection is not that audit. The [research agenda][agenda] was read
for E1/D1 evidence boundaries. This design reuses existing reports and adds
no research log, measurement, inferred timing or backfill requirement.

For this report, actual work is read-only Git/source/specification and
issue/PR inspection, writing this Markdown document and focused document
integrity checks reported in the Draft PR. No capability profile, full test
set, parser, checker, ATP or Algorithm was run. Changed formal definitions:
**none**. Status: plan **drafted**; new Mizar artifacts **not mechanically
checked**; semantic execution **not attempted**; representation/refinement
theorems **not proved**. Local/linked proof counts, pilot execution,
independent R generation and P ⇒ R validation receive no additional credit.

Outstanding work is independent plan review, capabilities at the required
pin, representation and operation proofs, executable correspondence, and a
separately authorized supported migration. The Draft PR and summary on #38
carry this report tag; neither closes #38 nor requests merge. Existing
definitions, external contracts, proofs and examples remain the working
interfaces while those obligations are blocked.

[z5]: https://github.com/aabaa/mizar-evo-formal/issues/38#issuecomment-7869756672
[coordination]: https://github.com/aabaa/mizar-evo/issues/30#issuecomment-7869756352
[review]: https://github.com/aabaa/mizar-evo-formal/pull/141#issuecomment-7869748228
[prior-plan]: https://github.com/aabaa/mizar-evo-formal/blob/fee509036b0d310643de64676108157c2c7af695/formal/representation-refactoring.md
[prior-evidence]: https://github.com/aabaa/mizar-evo-formal/blob/fee509036b0d310643de64676108157c2c7af695/tests/capabilities/lib02/README.md
[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#52-syntax
[constructors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#55-constructors
[selectors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#57-field-access-selectors
[encoding]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md#58-logic-encoding-details
[iteration]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md#2024-collection-loop-for--in
[audit]: https://github.com/aabaa/mizar-evo-formal/issues/63
[agenda]: https://github.com/aabaa/mizar-evo-research/blob/main/research-agenda.md
