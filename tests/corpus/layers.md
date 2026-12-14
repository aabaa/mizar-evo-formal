# Paired-design layers and independent hypotheses

This is the layer contract for all 35 designs in [pairs.json](pairs.json).
These are mathematical input hypotheses and expected outcomes. Production
output supplies no evidence for them. They specify no #19 runtime schema.
Report one group per V-ID, including its subcases and counterparts. See
[TEST-01 progress](../../README.md#transport-parsing-and-tests) for execution
and deferrals, and [proofs and evidence](../../README.md#proofs-and-evidence)
for soundness.

## Three layers

- **L — logical rule:** well-formed closed formulas/sequents and stipulated
  signature/background suffice to ask whether `B |= All(P) -> All(R)`.
  A countervaluation refutes that implication; a true implication alone says
  nothing about the origins or admissibility of its input rows.
- **A — bundle admissibility:** independently justified exact premises and
  guards, their origin witnesses, full applicable lexical contexts, allocated
  free IDs/shared assignments, signatures/identity maps, request/revision and
  input/output association, and exact acyclic transitive prerequisite ledgers.
  All required rows and correspondence/coverage must also be present. A's
  failure cannot be repaired by an L result, even identity or a tautology.
- **I — integrated translation validation:** A, complete coverage, and an
  independently checked sound L rule or checked implication evidence must all
  succeed. Mathematical eligibility is conditional on that rule being
  implemented in #19 and justified under #56. An identity-only implementation may
  report Unsupported for other sound rules. No case claims source theorem
  validity, production Kernel assurance, or unconditional reference validity.

The table below assigns intended layers and prerequisites/outcomes to every
existing design. For a rule-only case, its `expected` names an L expectation,
not eligibility of the literal bundle for I. Other `eligible-*` outcomes are
conditional I expectations under the stated A hypotheses. Negative I outcomes
never assert a checked counterexample unless the L argument supplies one.

## Common admissible baseline

Use this baseline only where the table specifies it, before any isolated
mutation. Binding/revisions, signature and empty B are exactly the literal
case defaults. Independently stipulate each row's source slot under
`hand-design/{case-id}` and request `test01/{case-id}`, its event/stage,
complete required-row inventory, and the stated identity/group correspondence.
`stipulated-independent-fixture` denotes that exact row-origin hypothesis;
the string alone would authenticate nothing in a real request.

Rows with no variables have empty allocation and the unique empty alpha0.
The full c0 lexical context is empty, on both sides. With no premises or
guards, the exact premise-witness set is empty, side-direct={}, support={},
and no extension or accepted receipt is present. All common opaque symbols
are aligned by identity. Default same-ID coverage covers every row of both
bundles; an explicit group map must cover every required member and retain
the stipulated original source correspondence, event and context, even when
grouping changes row events. These are independent fixture hypotheses, not
conclusions obtained from equal formulas or an exporter status bit.

Overrides must justify every nonempty premise/guard; the generic origin
string does not do so. In particular c0 never implicitly contains h or G(x).
Missing/foreign metadata in a negative is left missing/foreign. No P field
supplies absent reference metadata. Prerequisite coverage checks every row,
including unused or false pending goals, without accepting any pending claim.

## Complete design mapping

| Design | Intended layers | Prerequisites and expected outcome |
| --- | --- | --- |
| V01 | L, A, I | Baseline; complete identical rows permit the checked structural rule, even if p is false. |
| V02 | L, A, I | Baseline; conjunction elimination is sound; I additionally requires that checked rule. |
| V03 | L, A, I | Baseline admission; p=true,q=false refutes P→R. No I validation. |
| V04 | L, A, I | Baseline row origins, but incomplete coverage fails A/I; p=true,q=false also refutes L. |
| V05 | L, A, I | h has no origin in empty B/c0 and no earlier row; A fails. h=false,p=false also refutes L. |
| V06 | L, A, I | Baseline overridden only by independently justified common B={h}; exact P witness `tr_premise(h,{},0,h)`, empty R witnesses. Full c0 stays empty; supports/side-direct={}. Modus ponens permits I only with its checked rule. |
| V07 | L only | Literal c0 provides no origin for R's h. Closed p→(h→p) is sound; literal A/I eligibility is not claimed. The bounded admissible counterpart below supplies h's lexical origin. |
| V08 | L, A, I | Baseline; the complete explicit permutation retains each source slot/event and all row metadata. Checked complete matching is eligible. |
| V09 | L, A, I | Baseline plus the explicit independently stipulated group/source correspondence; all P/R rows covered. Splitting needs a checked group rule. |
| V10 | L, A, I | Same group hypotheses as V09 in the merge direction; both P members required. Merging needs a checked group rule. |
| V11 | L, A, I | L implication is sound; omitted o1 coverage fails A/I independently. |
| V12 | L, A, I | Each claimed earlier-row origin must precede its consumer; the cyclic P ledger fails A/I. p=q=false also refutes L. |
| V13 | L, A, I | P's missing prerequisite supplies no origin/support and the required q row is absent; A/I refuse. The same p=q=false valuation refutes L. |
| V14 | A, I | Baseline before each separate binding mutation. Each candidate must match its own frozen requested identity; a mismatch refuses I despite identical formulas. |
| V15 | L only | Closing each whole guarded implication yields alpha-equivalent bound formulas. Literal c0 does not justify G, nor does the bound rename align different row free IDs. See the separate admissible counterpart below. |
| V16 | L only | Well-formed closed formulas under the stated signature; the two-element countermodel refutes independent closure of premise and goal. No integrated bundle hypothesis is supplied. |
| V17 | L only | Both row free IDs stay distinct under one assignment before closure; the displayed valuation witnesses failure, hence so does universal closure. No occurrence-wise renaming or integrated bundle hypothesis is supplied. |
| V18 | L, A, I | h/q guards have no origins in c0/B; A fails. The stated valuation also refutes L; no I validation. |
| V19 | L, A, I | P cannot justify h from c0/B; its required guard row/coverage is missing. A/I fail and the stated valuation refutes L. |
| V20 | L, A, I | Distinct opaque identities with no justified map fail alignment; the countervaluation also refutes L. Shared spelling cannot repair A/I. |
| V21 | L, A, I | Baseline except the literal complete bijection and its model-table transport, identity on all other symbols. This independently stipulated interpretation correspondence permits the checked map rule. |
| V22 | L, A, I | Baseline with classical FOL; checked double-negation elimination is eligible, otherwise Unsupported. |
| V23 | A, I | Baseline before each isolated foreign context/assignment/stage/event mutation; A/I refuse without repairing it from the other side. |
| V24 | A, I | Baseline before each isolated field removal; missing exact metadata blocks/refuses A/I. |
| V25 | A, I | The extra P axiom/model restriction lacks independent reference-model coverage. A/I are Unsupported/Blocked despite any implication under that restriction. |
| V26 | A, I | The export is unavailable; P=[] is no authenticated complete bundle. Block/refuse I, with no semantic counterexample inferred. |
| V27 | L, A, I | Baseline and complete identity coverage; L identity is sound. The route subcases below separate admission, bridge credit, other checked rules and whole-checker outcomes. |
| V28 | I process boundary | A process crash, process resource limit or truncated envelope supplies no semantic result, even for the baseline identity request. It is not a semantic refusal or bridge-only failure. |
| V29 | L, A, I | Baseline; checked structural identity is eligible. An untrusted production accepted bit changes neither admission nor translation sufficiency. |
| V30 | L, A, I | P omits the independent existence row and support and has no earlier origin for h; event ownership also mismatches. A/I refuse; the stated valuation refutes L. |
| V31 | L, A, I | Baseline plus the exact earlier-claim witnesses/support below. Complete matching is eligible; q remains a pending obligation. |
| V32 | A, I | Start with ASSOC1's complete independently bound Ir/Im and result; each ASSOC2 metadata mutation refuses despite equal displayed formulas. The p rows are only an identity illustration. |
| V33 | A, I | Start with CTX1's actual allocation/assignment and full let/assume context, with all three row-34 witnesses and support {27}. The displayed G/U rows illustrate the context mutation, not a second authenticated SRC-06 trace. Placeholder replacement fails A/I. |
| V34 | L, A, I | Baseline and complete group/source correspondence; L is sound and A holds, but the necessary group rule is explicitly unavailable. I is Unsupported with no successful alternative stipulated. |
| V35 | L, A, I | A named but absent P member is not complete coverage; A/I refuse and p=true,q=false refutes L. |

## Bounded admissible counterparts and witnesses

**V07:** Keep the literal rule-only input unchanged. For its integrated
counterpart, replace c0 on both sides by the same independently stipulated
c_h: allocation={}, full lexical context={h}, shared empty alpha0, in scope
at event 1 of this request/stage. Its exact lexical-assumption occurrence is
an independent reference input hypothesis. R selects premise h with exactly
`tr_premise(h,{},1,(1,h))`; P selects no premises and has no premise witnesses.
Both retain full c_h, support={}, side-direct={}, all other baseline bindings
and complete same-ID coverage. P may omit h from its selected premises;
it may not claim an empty full applicable context. L weakening plus these A
hypotheses permits I only with the checked rule. Removing h's context/origin
leaves the L implication true but defeats A/I.

**V15:** The literal L closures are `forall x.(G(x)->U(x))` and
`forall y.(G(y)->U(y))`; x/y there are bound names. `closure_bound_rename`
describes only that operation. Before closure, row x/y denote different
opaque free identities; a spelling change establishes no mapping or shared
assignment. The literal rule-only design supplies no guard-origin witness.

For an integrated counterpart, independently stipulate one lexical binder
occurrence b at this source/request, with an allocated free ID a, exact
lexical guard G(a) and shared assignment alpha:{a}→D. Align both rows to a
and the same full context C={G(a)}, independently of their printed names.
The exact guard witness on each side at event 1 is
`tr_premise(G(a),{},1,(1,G(a)))`. There are no other premises, support or
side keys; the complete single-row correspondence and all baseline bindings
are retained. The resulting rows coincide before closure; their displayed
bound names may differ after closure. Alternatively, retaining distinct x/y
requires an independently justified bijection rho:{x}→{y} tied to that same
binder occurrence, C_R=rho(C_P), and assignments alpha_R(rho(x))=alpha_P(x)
for every value, transporting every guard/premise/goal occurrence together.
That is an explicit free-ID/context/assignment alignment followed by closure
and alpha comparison, not alpha equivalence of free variables. Without the
independent binder/guard/mapping hypotheses, no I eligibility follows.

**V31:** On each side, o1 at event 1 has exact source slot o1, empty full
c0, empty premises/witnesses/side-direct/support, and goal q. Row o0 at
event 2 has exact source slot o0, the same full c0 and empty allocation,
premise q with exactly `tr_premise(q,{o1},2,1)`, side-direct={}, and support
{o1}. Here o1 is the literal row label for event 1; its support is empty,
so {o1} is already transitively closed. Both stages are S0, with the same
request and shared empty assignment; no failed ID or extension is present.
The independently stipulated applicability of the earlier empty full context
is exact. The explicit coverage map retains both rows despite permutation.
This is conditional generation/comparison, not q's proof or accepted use.

## V27 route outcomes and V28 boundary

V27 keeps P=R=p and the common admissible baseline. Its `route_expectations`
are bounded observations of optional attempts, not a required invocation order:

| Subcase | Bridge credit | Other route | Whole-checker expectation |
| --- | --- | --- | --- |
| a | None for unknown/unsupported/timeout/error | Independently completed checked structural identity, with A and complete coverage | Validation permitted only on structural identity's checked basis. |
| b | None for the same inconclusive observations | No successful justified route has completed | No Validated result on that attempt; inconclusive/refused/unsupported as appropriate, not a proved counterexample. |
| c | None for UNSAT with unchecked evidence | Consider both a checked structural success and no successful justified route | Respectively eligible on structural identity alone, or no Validated; never bridge credit. |

In b the identity rule is mathematically available; the observation stipulates
no completed checked success, not a refutation of identity or an instruction
to disable the fast path. A completed checker using it can take a instead.
No bridge failure overrides an independently successful sound route. Optional
ATP has no success credit without independently checked evidence or a proved
checker rule, and cannot bypass A or complete coverage. The design adds no search engine,
scheduler or mandatory bridge call. See [execution status](../../README.md#transport-parsing-and-tests).

V28 instead records process-level failure/no complete semantic payload.
A malformed or blocked request fails admission before any route can validate
(V14/V23–V26/V32–V33). A global exhausted budget before a justified complete
result is an incomplete whole-checker attempt, possibly transported as no
semantic result; it is not the optional bridge's local timeout in a/c.
None of these unsuccessful attempts proves the reference or a counterexample.
These layer distinctions remain requirements for #19 and the #56 soundness
work, without changing either issue's dependencies or implementation scope.
