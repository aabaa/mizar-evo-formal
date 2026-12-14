# STG1 staged sufficiency instantiation

This instantiates the corrected [TEST-01 STG1](../tests/corpus/resolved.md#stages)
and the [staged induction](soundness.md#staged-origin-and-model-extension-induction).
All reasoning below is an **informal conditional derivation**. See [ASSURE-01 progress](../README.md#proofs-and-evidence)
and [corpus runs](../README.md#transport-parsing-and-tests) for checks and execution. The explicit
model constructions are witnesses to inspect, not proof credit from a table.
[soundness_stg1.miz](soundness_stg1.miz) records concrete semantic targets;
existing `DefExampleOldModel` is reused for the initial-model obligation.

## Exact request and coverage

Use request `test01-stages`, artifact `hand-resolved-stage-v1`,
event_count=6, no failed IDs and **U={0,1,3,5}**. The registration set is
empty and is distinct from U. There are exactly four obligations, not zero
and not six. Retain these exact domains:

| Map | Domain / values |
| --- | --- |
| O, Q, F.premises, F.side_direct | Exactly U. Each side_direct value is {}. |
| F.contexts, F.provenance | 0..5. Every context is (G={},C={}); raw slots retain their original artifact identity. |
| F.signatures | Boundaries 0..6: S0,S0,S0,S1,S1,S2,S2. |
| F.extensions | Exactly {2,4}: Xf then Xg. |
| F.premises | Empty at 0,1,3; at 5 exactly premise(af,{0,1},3,2) and premise(ag,{0,1,3},3,4). |

All empty-context rows share the empty assignment alpha. Other assignments
below are the appropriate parameter/result assignments in the same model
domain, not an independent closure of each premise.

Df is the retained identity `means` definition; Dg is fresh `equals` g(x)=f(x).
Lf=(d=0,e=2,visible={},positions={},source_origin=(artifact,Df)).
Lg=(d=3,e=4,visible={Df},positions={Df→0},source_origin=(artifact,Dg)).
Full stamps include the old signature, V, declaration and immutable location.
Retain the exact source-static stamp hypotheses with direct={} for each.
No synthetic byte span or accepted release receipt is fabricated.

| Event | Signature / row or edge | Full support / origin |
| --- | --- | --- |
| 0 | S0, E_f, introduction key 0 | {}, owned kind 1, stamp_f, slot 0 |
| 1 | S0, U_f, introduction key 1 | {}, owned kind 1, stamp_f, slot 1 |
| 2 | S0→S1, Xf, goal_ids={0→0,1→1} | {0,1}; exact af and static stamp |
| 3 | S1, G_g, mandatory result goal key 3 | {0,1}; kind 1, stamp_g, slot 3 |
| 4 | S1→S2, Xg, goal_ids={3→3} | {0,1,3}; exact ag and static stamp |
| 5 | S2, H, A={af,ag} | {0,1,3}; original terminal claim provenance |

Parameter/result types are bare object, so declaration-time inhabitation
support is empty, justified by the nonempty-domain/core hypothesis.
There is no local registration from which to manufacture more support.
Goal G_g at 3 is required despite omitted optional source coherence.
The goal-kind key 3 is distinct from the origin-kind tag 1.

## Initial background and old-model admissibility

S0,V,B0,M0 are exactly `def_demo_signature/vocabulary/background/model`.
S0 has no functions and unary O,Set,A. M0 has domain {0,1}, O={0,1},
Set={0}, A={0}. B0 consists **only** of:

- forall x. O(x);
- forall x. Set(x) -> O(x);
- exists x. Set(x);
- exists x. Set(x) & A(x).

The unary extensions consist of exactly well-formed singleton argument
tuples; empty function tables are appropriate to S0. The domain is nonempty.
For every domain element O holds; Set membership implies O. Value 0
witnesses both existentials. Thus this is the explicit semantic argument for
`DefExampleOldModel`. B0 is closed/well formed already in S0, and contains
no af, ag, f or g. Object universality, set-to-object and set inhabitation
give the required core theory for V. A's declared object base holds.
This is a synthetic model argument conditional on the set/FOL definitions,
not an existence/consistency proof for the actual Mizar-evo foundation.
Source/request/static authentication remains separately stipulated.

## Introduction and both reduct-preserving expansions

The following notation abbreviates the existing explicit guarded ASTs and
their closure witnesses; it changes no conjunction normalization rule.

E_f = forall x. (O(x) & true) -> exists y. (O(y) & y=x).
For every old-model x with its domain guard, take y=x. Result typing follows
O(x). U_f says any two object results y,z equal to x are equal to each other;
identity transitivity gives y=z. These arguments hold in **every** S0
B0-model, not just the two-element instance. Rows 0 and 1 have empty
premises/contexts; their correctly closed obligations imply those actual
goals. Their truth precedes edge 2.

For each guarded parameter Df therefore has a unique typed result. Extend
only f's total unary table by f(x)=x; on this fixture O is universal, so
there is no outside-domain case. Call the result M1 at S1.
Every old tuple table and the domain is unchanged, hence the exact reduct
relation holds. The defining formula
af = forall x. (O(x)&true) -> (O(f(x)) & f(x)=x)
holds under every parameter assignment. B1=B0∪{af} is justified only
**after** edge 2. Boundaries 0,1,2 have M0; 3,4 have M1.

At declaration/goal 3, evaluate f(x) in the old S1 model M1. Its value is x.
Thus G_g = forall x. (O(x)&true) -> O(f(x)) holds. More generally G_g
holds in every S1 B1-model from af and O. This establishes actual old-term
definedness/result typing, not a proof using g. Dg's own required SRC-04
correctness set is empty for this `equals` declaration, but SRC-06 adds
mandatory key 3. Full edge support is {0,1,3}, retaining Xf's transitive
support even though row 3 has no selected premise witnesses.

Extend only g's unary table by the already determined value f(x), retaining
all of M1 including its full f table; call this M2 at S2. The exact S1 reduct
holds, and
ag = forall x. (O(x)&true) -> (O(g(x)) & g(x)=f(x))
holds for every x. B2=B1∪{ag} is licensed after edge 4.
Boundaries 5,6 have M2. Thus the complete path has entries
[M0,M0,M0,M1,M1,M2,M2], including repeated no-extension boundaries.
It is not merely a terminal model annotated with fabricated predecessors.

For every old formula p, old allocation G and valid g/stack, show preservation
from M0 to M1, M1 to M2, and transitively M0 to M2 by syntax induction.
Terms retain lookup values and all old function tables. Atomic predicates
and equality keep their truth; Boolean connectives preserve the equivalence.
Quantifiers range over the same {0,1} and push identical values, so their
induction hypotheses hold at every pushed stack. This establishes the
informal all-assignment argument, beyond enumerating selected closed facts.
It requires [`DefOldFormulaPreserved`](../README.md#source-judgments).

## Terminal claim and stage validity

At 5 both premise origins refer to strictly earlier licensed edges, with
their full supports. M2 satisfies af and ag at the **same** empty assignment.
For arbitrary x satisfying O(x)&true, af gives f(x)=x; ag gives g(x)=f(x).
Transitivity yields g(x)=x, so
H = forall x. (O(x)&true) -> g(x)=x.
The argument holds in every S2 model satisfying af,ag; therefore the row
closure (AND {af,ag})->H is valid under B2. E_f,U_f,G_g and this closure,
with exact key domain U, supply the four required stage-validity targets.
This is logical sufficiency reasoning, not just an association assertion.
No ordinary accepted-release J is supplied on this pending staged track.

For a conditional P/R comparison, retain identical schedules/edges, full U,
contexts, origins, supports and the corrected identity basis. Supply actual
P stage-validity independently. The [#56 transfer target](../docs/roadmap.md#assurance-and-composition) would then yield
these R stage validities; the staged reference target yields the path and
claim. No validity is obtained merely by equal P/R bytes.

## Boundary controls

These are small **hand-reasoned mathematical controls**, conditional on the
same set/FOL and model-extension obligations above. They add no test runner,
authentication record or proved target. The full six-event STG1 and all its
negative controls remain unchanged.

For the empty earlier ledger F0 take event_count=0, background B0,
U=O=Q=failed={} and contexts/provenance/premises/side_direct/extensions
all empty. Its signature graph is exactly {0→S0}; the path is exactly
{0→M0}. The event domain is empty, while both boundary domains are {0},
the successor of 0. With the stipulated initial B0-model, the no-event
schedule/path conditions are vacuous and B_0=B0. Boundary i=0 therefore
has the required signature and model lookup. TR-06's I.site=F0.event_count
is compatible with this lookup. There is no earlier obligation or extension
to invent; source/static/input authentication and the Algorithm contract,
reference VCs and their actual validity remain independent premises.

For a genuine three-event prefix F3, restrict STG1 to events {0,1,2},
retaining Df's exact declaration/goal origins, immutable Lf/static stamp,
E_f/U_f and Xf, with no g declaration or later rows:

| Map / parameter | Exact prefix value or domain |
| --- | --- |
| event_count; U; failed; registrations | 3; {0,1}; {}; {} |
| O, Q, premises, side_direct | Exactly {0,1}, with original rows/goals and empty premise/side sets. |
| contexts, provenance | Exactly {0,1,2}, retaining the original empty contexts and raw slots. |
| signatures | Exactly {0→S0,1→S0,2→S0,3→S1}. |
| extensions | Exactly {2→Xf}, with goal_ids={0→0,1→1} and edge_support={0,1}. |
| path | Exactly {0→M0,1→M0,2→M0,3→M1}. |

Here M1 is the genuine first-definition model constructed above; its reduct,
introduction truth and af satisfaction depend on the same hypotheses.
Graph shape alone establishes none of them. Removing later events changes none
of Xf's prerequisites, declaration order or strict introduction-before-edge
requirements. This is a mathematical prefix, not a claim that a current
resolved-record generator emitted a terminal row.

The successor boundary domain is exactly {0,1,2,3}. Thus i=0,2,3 are
admitted: lookups give (S0,M0), (S0,M0), (S1,M1), respectively. At i=2
edge 2 is not yet earlier, so B_2=B0 and af is unavailable. At terminal
i=3, 2<3, so B_3=B0∪{af}; the new signature S1 includes f and M1
satisfies af. This is precisely the stage immediately after a genuine
extension, usable with TR-06's I.site=F3.event_count=3. No obligation at
event 3 or provenance/context entry there is added to the earlier ledger.
The Algorithm's own VC/source association remains separately required.

At i=4, `fol_value(path,4,H)` cannot hold for any H: `FolValueDef` would
put pair(4,H) in path, while `FolGraphDef` requires every path member to
be pair(j,J) with j∈{0,1,2,3}. Pair injectivity would force j=4, a
contradiction. The same argument excludes i=1 from F0's singleton path.
No invented lookup outside the graph can satisfy `AssureAlgorithmOnPath`.
This uses the exact existing domain relations, without a duplicate bound.

Boundary admission alone establishes no VC validity: even at i=3 a false
closed VC is invalid in the displayed B_3-model. Conversely, terminal
TR-06 placement does not conflict with the retained path/background
premises; they supply S1,M1,B_3 while complete Q validity, genuine Nat
interpretation for totality and all source/static/production assumptions
require independent justification. No accepted release receipt or completed soundness
proof follows from any of these controls.

## Negative controls and unresolved checks

Each mutation below starts afresh from the exact complete fixture.

| Control | Why the proof step fails |
| --- | --- |
| Use U={} because registrations={} | O/Q/premise/side domains lose four required rows. Complete coverage and source authentication fail. |
| Put af in event 1 premises or in initial B | af is not well formed in S0 and edge 2 is not earlier than 1. It cannot prove its own introduction. |
| Put g in G_g or swap S1/S2 boundaries | Old-signature introduction/formation fails, regardless of terminal well-formedness. |
| Omit U_f row 1 or support 1 from Xf | Missing correctness/complete edge support; no justified unique-witness extension. |
| Omit row 3 from Xg | Empty optional coherence cannot replace mandatory old result typing. |
| Omit transitive 0/1 from g/claim support | Exact whole-stage/prerequisite union fails; formula truth does not repair metadata. |
| Change stamp_g or reuse an equal goal from another event | Declaration/goal/static authentication and owned provenance fail. |
| Replace E_f by a false goal under premise false | The implication can be valid, but false has no admissible origin in empty C/B0. Earlier forged claims fail their own row. |
| Supply terminal validity only | No old-stage model-extension coverage has been established by that hypothesis. |

Corrected [ASSOC1/ASSOC2](../tests/corpus/resolved.md#association) retain
registration declaration/goal events 0/1 (only 1 is a row), shifted f/g
rows 2/3/5 and a separate terminal claim 7, with U={1,2,3,5,7}. Association checks bind exact input/output/owner maps and coverage;
they prove no introduction goal or H. The mathematical STG1 terminal claim
is not a requirement that the current resolved-record Algorithm generate it.
See [ASSURE-01 progress](../README.md#proofs-and-evidence) for proof status.
Neither deferred corpus cases nor a check of the domains proves these targets.
