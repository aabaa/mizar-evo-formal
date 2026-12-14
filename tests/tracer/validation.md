# TR-05 three-layer comparison regressions

[Issue #19](https://github.com/aabaa/mizar-evo-formal/issues/19) adds
[validation_fixtures.miz](validation_fixtures.miz) and
[validation.miz](validation.miz). The comparison inventory excludes setup
and generation failure guards. An empty failure set is the expected normal
return. See the [README progress record](../../README.md#reference-generation-and-comparison)
for execution and proof status and the [#19 self-review](../../tracer/validation-review.md)
for syntax and text checks.

The [Checker contract](../../tracer/validation.md) states the exact fragment,
pinned authorities, input assumptions and refusal meanings. Tests import #17's
unchanged complete hand-authored ASTs and resolved registration/definition
fixtures. New zeroary atoms p/q/h are mathematical FOL carrier values, not
invented Mizar-evo source syntax. Tiny revision/export byte fields are explicitly
**synthetic**; no hand P claims to be an actual production export. Test
membership sets stipulate external premises only; no authentication, receipt,
accepted status or production theorem proof is produced.

## Layer L: rule soundness expectations

`tv_test_rules` has 12 comparisons, with no integrated admissibility assertion.

| Local case ID | Independent argument / expected rule result |
| --- | --- |
| 0 | Identity P=p, R=p: true even when p is false. |
| 1, 11 | P=p&q or q&p entails R=p by conjunction elimination. |
| 2 | Reverse p→p&q refuses; p=true,q=false refutes the claimed sufficiency. |
| 3 | P=p entails R=h→p (V07 L only); it supplies no origin for h. |
| 4 | P=h→p does not entail R=p; h=false,p=false is a countervaluation. |
| 5 | Under stipulated common B={h}, (h→p)→p is sound (V06 L only). |
| 6 | Double negation is classically sound but unimplemented; no rule credit. |
| 7 | Displayed bound-name changes have the identical locally nameless tree. |
| 8 | Free x/x versus x/y cannot be identified by alpha conversion; two unequal assigned values separate them. |
| 9, 10 | Dangling bound node and undeclared predicate are malformed, never a sound local rule. |

`TvLocalRuleSound` separately requires correct closure of the **whole**
implication and preservation of one assignment. V16/V17's independent-closing
and occurrence-renaming countermodels remain in the unchanged TEST-01 corpus.
This limited rule procedure is not a truth evaluator or complete FOL prover.

## Layer A: bundle admissibility expectations

`tv_test_admission` has eleven comparisons. Its one-row event-1 baseline retains
complete three-stage signature data, all event contexts, provenance,
empty witnesses/support/side uses and injective complete symbol origins.
The row is a pending p, which need not be true. Its unique exact row inventory
and identities are independently stipulated fixture hypotheses.

| Local case ID | Independent expectation |
| --- | --- |
| 0 | The complete baseline satisfies the finite admission judgment; no reference-generation association is claimed at this layer. |
| 1, 2 | Missing closed row or repeated row enumeration refuses. |
| 3 | Well-formed valid `(false -> p)` has a selected premise absent from its witness table; refuse. |
| 4 | Forged lexical false witness has no false in full C; refuse despite the valid implication. |
| 5 | Self-prerequisite fails strict earlier-event order and exact origin support. |
| 6 | Missing symbol origins fails complete signature-map domain. |
| 7, 8 | Foreign assignment or altered full lexical context fails exact alignment despite equal goal bytes. |
| 9, 10 | A genuinely empty complete bundle is admissible at this layer; a malformed B still refuses, even with no rows to traverse. |

The complete ledger additionally rejects missing/future/failed/cyclic or
nontransitive prerequisite rows using inherited SRC-06 judgments. A finite
origin graph and common identity maps still do not authenticate the external
source/export input; that premise remains separate.

## Layer I: associated complete translation validation

`tv_test_integrated` has 12 comparisons using #17's exact 25-byte falsum AST.
The generated complete R has the pending falsum row at source event 3.
`tv_test_s0` retains its entire independent input/output association. The
baseline compares a hand P with identical rows, contexts, stages, independent
symbol/free identities and assignment; validation of the translation relation
is eligible although neither bundle's falsum goal is valid.

Expected controls: structural success with exact echoed binding; missing
external admission blocks; wrong frozen request bytes blocks; empty P/missing
closed row/foreign assignment refuse; missing P identity map is unsupported;
stronger goal `false & false` validates on the conjunction rule; adding an
unlicensed false premise refuses even with a valid sequent; a resolved
four-tuple without the complete independent input blocks; unknown profile is
unsupported. Equal complete identity maps on both sides with a wrong reference core identity also block. Mutation calls receive fresh synthetic membership so internal
admission/association gates are exercised, rather than every test trivially
failing for absent membership. This does not assert that an authentic external
producer could justify a forged request.

`tv_test_weak_premises` adds five comparisons on the unchanged 136-byte
`trc_fixture_id`. Baseline complete matching is eligible. P then omits the
first row's selected equality premise and its exact lexical witness, retaining
all selected guards, full lexical C, allocated free IDs/shared assignment,
owned event, support and remaining rows. The equality goal is unchanged;
P→R follows by premise weakening. Its recomputed closed sequent uses **one**
whole implication under the same G. This is a bounded admissible V07/V15
counterpart, distinct from their literal L-only records. Removing full C or
the selected guard's witness separately refuses. A complete bijective free map with foreign binder origins on both sides blocks against the independent S0 input. Later pending claim support
stays in the full bundle; no earlier claim is proved or activated.

`tv_test_resolved_association` has ten comparisons: the original eight association
cases plus the two B1 controls below. Registration-only and mixed
definition/registration cases each get a positive exact association,
a swapped own registration event, a moved declaration position, and a complete but reference-inconsistent identity map. The
independent `TvResolvedInput` retains F, TypVocabulary, registration ownership,
positions, enumerations and failed IDs. The mixed case imports #17's complete
old-signature registration/existence/uniqueness rows and fresh-symbol extension
at event 3, retaining its frozen declaration/static stamp and exact edge
support. Maps come from the retained vocabulary/declarations and cover the entire final signature including the new function; its fresh declaration ID is disjoint from core IDs.
The two input mutations block even if displayed formulas agree; no identity
is backfilled from P. The four-tuple-only negative above independently covers
missing vocabulary/input retention. TEST-01 ASSOC1/ASSOC2 and STG1/STG2 are separate
mathematical records. See [TEST-01 execution status](../../README.md#transport-parsing-and-tests).

## Stage-local transfer expectations

The existing mixed resolved positive is unchanged: S_0 through S_3 use the
old signature S, extension event 3 introduces its fresh unary function, and
S_4 is N. Registration/existence/uniqueness rows 0/1/2 remain old-signature
rows with their exact introduction/static support. The positive asserts only
conditional translation validation, **not** truth of those pending rows.
The two new comparisons run only for this mixed frame:

| Local case ID | Independent expectation / layer |
| --- | --- |
| 9 | Add the defining sentence to original B. It is closed/well formed in N, but mentions the fresh function absent from S_0; `tv_bundle` refuses at A. This exercises the initial-theory requirement with a well-formed terminal sentence; it does not claim the old integrated checker admitted it (independent generation already checks S_0). |
| 10 | At introduction row 1, cite extension event 3's exact axiom/support as a tag-3 origin. `tr_premise_origin` refuses: 3 is not earlier than 1 and the fresh-symbol sentence is unavailable in S_1. A future axiom cannot prove its own introduction. |

The following **mathematical regression expectations** exercise the exact
`TvBasisStageValidityTransfer` contract. Count them separately from Algorithm
comparisons. See [stage-transfer proof status](../../README.md#proofs-and-evidence).

| Hypotheses / control | Expected reasoning |
| --- | --- |
| Well-formed exact aligned basis and separately stipulated P validity at each S_i under B_i | Derive R validity at those same S_i/B_i by the stage-local rule; shared G/C/assignment and whole-sequent closure are retained. No terminal-to-old inference. |
| Old-stage row with P selecting fewer justified premises than R | From A_P subset A_R union B subset A_R union B_i, any B_i model satisfying A_R satisfies A_P. P stage validity supplies its goal and the supported goal rule supplies R's. |
| Replace P stage validity by terminal `tr_valid_bundle` only | No staged conclusion from this contract; the old conditional terminal result remains available. This control supplies no model coverage or expansion premise. |
| Add an own/future defining axiom to the introduction row's B_i | Violates the exact stage background/origin hypotheses; no transfer credit. A pending edge is not an unconditional assumption. |

Closure, embedding, background and local rules each require supporting
proofs. The generator returns complete pending rows, without a terminal-claim
extension or proof search. See the [#23/#56/#26 division of proof and
composition work](../../docs/roadmap.md#assurance-and-composition).

## Whole-request result association expectations

`tv_test_result_association` adds four **identity-only** comparisons for N2.
The synthetic packet here is not admitted at I, and its tiny returned byte
sequence is not a decoded/executed `Validated` result. Membership merely models
the external immutable association hypothesis in the [consumer contract](../../tracer/validation.md#exact-consumer-association-owner-n2).

| Local case ID | Independent expectation |
| --- | --- |
| 0 | Same complete C, frozen expected binding, exact returned bytes and invoking identity have the same association stamp. |
| 1 | Change the independent input while retaining TvBinding and both entire bundles (hence every candidate row-pair basis). The old association is unavailable; no result reuse. |
| 2 | Change the returned bytes alone: the old association is unavailable. |
| 3 | Change the invoking checker/runtime/codec identity alone: the old association is unavailable. |

The consumer must also independently establish faithful exact request/result
encoding/decoding, actual invocation/normal return and the expected tool
identities. These premises remain explicit in #56/#26. Neither a mathematical
stamp nor a content ID authenticates the association. The synthetic fixture
produces no authenticated receipt and cannot justify cache reuse.
See the README for [runtime and codec availability](../../README.md#transport-parsing-and-tests).

Inventory: L=12, A=11, integrated S0=12, resolved association/stage controls=10,
weaker-premise=5, external association identity=4: **54**. Setup failure guards
and the four mathematical expectation rows above are excluded from that count.

## Corrected TEST-01 handoff

[All 35 paired designs](../corpus/layers.md) retain their own L/A/I hypotheses
and hand arguments. Their JSON is **design data, not this runtime schema**.
This issue does not parse that notation in Python, change expectations to
production verdicts, alter frozen fixture hashes or promote deferred groups.
Draft calls do not count as corpus passes.

| Corpus cases | v1 coverage / explicit limit |
| --- | --- |
| V01–V03, V06/V07 | Identity, immediate conjunction elimination, correct direction, justified common-background premise and weaker selected premises. L-only literals stay L-only. |
| V04/V05/V11–V14/V18–V19/V23–V26/V30 | Complete domain, origins/guards, prerequisite DAG and exact binding gates refuse; no counterexample inferred just from refusal. |
| V08/V29/V31 | Exact complete graphs allow order permutation and pending claims; untrusted accepted bit has no input field or credit. |
| V15–V17/V20–V21 | Bound alpha identity supported; unequal free IDs or nonidentity symbol maps unsupported until independently implemented sound correspondence. |
| V09/V10/V22/V34/V35 | Split/merge, double-negation and missing group members earn no unsupported rule credit; no changed domain is validated in v1. V34's explicit unavailable-rule hypothesis is retained. |
| V27 | No bridge route exists in v1: every unknown/unsupported/timeout/error/unchecked-UNSAT observation has zero credit. A completed structural basis can still validate independently. Without a completed basis there is no success. No attempt outcome becomes the whole-Checker result. |
| V28 | Retained host failure/resource/protocol controls supply no semantic result. Global incomplete attempts remain distinct from optional bridge-local timeouts. |
| V32/V33 | Exact retained resolved input/output and full contexts/assignment gates; no four-tuple-only or placeholder-context success. |

The [corpus results](../../README.md#transport-parsing-and-tests) distinguish
source, syntax and transport checks from the semantic groups. Those checks cannot establish
actual P/R comparison costs, serializer or ATP coverage, or Checker proofs.
H1/H2 and authentic input/core/static/export correspondence remain explicit
requirements. The [proof and evidence tracks](../../README.md#proofs-and-evidence)
separate #23/#56 and the [#37 plan](../../formal/proof-plan.md) from #7/#25.
These controls cannot establish end-to-end or source theorem verification.
