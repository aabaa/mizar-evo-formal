# TR-05 three-layer comparison regressions

[Issue #19](https://github.com/aabaa/mizar-evo-formal/issues/19) adds
[validation_fixtures.miz](validation_fixtures.miz) and
[validation.miz](validation.miz): **five draft test Algorithms, 48 conditional
comparisons**, excluding setup/generation failure guards. All are **unexecuted
and unproved**. They require the missing Algorithm runtime/library bindings and
codec; a returned empty failure set has not been observed. Syntax/text checks
are recorded in the [self-review](../../tracer/validation-review.md).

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

`tv_test_resolved_association` adds eight comparisons: registration-only and
mixed definition/registration cases each get a positive exact association,
a swapped own registration event, a moved declaration position, and a complete but reference-inconsistent identity map. The
independent `TvResolvedInput` retains F, TypVocabulary, registration ownership,
positions, enumerations and failed IDs. The mixed case imports #17's complete
old-signature registration/existence/uniqueness rows and fresh-symbol extension
at event 3, retaining its frozen declaration/static stamp and exact edge
support. Maps come from the retained vocabulary/declarations and cover the entire final signature including the new function; its fresh declaration ID is disjoint from core IDs.
The two input mutations block even if displayed formulas agree; no identity
is backfilled from P. The four-tuple-only negative above independently covers
missing vocabulary/input retention. TEST-01 ASSOC1/ASSOC2 and STG1/STG2 remain
additional deferred mathematical records, not newly executed cases.

## Corrected TEST-01 handoff

[All 35 paired designs](../corpus/layers.md) retain their own L/A/I hypotheses
and hand arguments. Their JSON is **design data, not this runtime schema**.
This issue does not parse that notation in Python, change expectations to
production verdicts, alter frozen fixture hashes or promote deferred groups.
The existing runner still reports every semantic group deferred; new draft
calls are not counted as corpus passes.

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

The 37 existing available source/syntax/transport checks can execute; these
48 new comparisons, all 66 corpus semantic groups, actual P/R comparison cost,
serializer/ATP tests (route not implemented) and all four soundness targets
have no semantic execution/proof result. H1/H2 and authentic input/core/static/
export correspondence remain explicit blockers, with #23/#24/#37 and #7/#25
assurance work separate. No end-to-end or source theorem verification is claimed.
