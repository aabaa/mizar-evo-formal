# ASSURE-05/v1 proof plan

Issue [#37](https://github.com/aabaa/mizar-evo-formal/issues/37), including both
[ASSURE-01](https://github.com/aabaa/mizar-evo-formal/issues/37#issuecomment-7280176131)
and [ASSURE-03](https://github.com/aabaa/mizar-evo-formal/issues/37#issuecomment-7283179783)
follow-ups. Baseline: `3acc2c5348dce47afe742d61682dc1a2a3c82fbb`.
This plan pairs mathematical statements with informal proof sketches.
The [target inventory](proof-plan-inventory.md) distinguishes the original
targets, examples and derivation bodies from the helpers added by #37.
See [proofs and evidence](../README.md#proofs-and-evidence) for the counts,
mechanical status and subsequent proof handoffs.

The unchanged specification/tool pin is
[`22d63fd0673b9b00e589ef4c363f67ca350277ec`](../docs/upstream-spec.md).
The scope is the reviewed LIB-01, FOL-01–04, SRC-01/v1.1, SRC-02/v2,
SRC-03–07, TR-03–06 and ASSURE-01/03 v1 interfaces, each with its existing
exclusions. S0 source support, resolved declaration support and resolved
Algorithm blocks remain distinct. E1, D2 and the proposed predicate-parentheses
authoring directions retain their separately recorded revisions; none repins
the normative language. [Chapter 16 §16.2][proofs] permits open statements;
it supplies no acceptance of these sources or of dependencies on open facts.

Independent authority for statement review is [types/guards, Chapter 3][types],
[modes, Chapter 7][modes], [predicate definitions, Chapter 9][predicates],
[functor introduction, Chapter 10][functors], [scope/imports, Chapter 12][modules],
[formula binding, Chapter 14][formulas], [registrations, Chapter 17][registrations]
(especially §§17.3.4, 17.7.1–3), and [Algorithm, Chapter 20][algorithms]
(old-state updates, exits, Pick, invariants/ranks and §§20.13.1/3/5).
Production behavior and differential agreement do not replace those rules.

## Dependency map and first slice

Arrows below are mathematical proof dependencies, not new issue-dispatch
gates. Detailed target-to-prerequisite edges and sketches are in the single
[inventory](proof-plan-inventory.md). GitHub remains the task queue.

```mermaid
flowchart TD
  F[Set foundation, pairs, finite ordinals and induction] --> C[Finite maps, sequences, enumeration and strict growth]
  F --> B[FOL formation, binding and substitution]
  B --> M[Evaluation, satisfaction and semantic substitution]
  C --> R[Registration finite closure, leastness and uniqueness]
  M --> RS[Conditional registration soundness]
  R --> RS
  C --> A[AST tree, scope and unique resolution]
  RS --> D[Declaration admissibility, expansion and old meaning]
  A --> T[S0 correspondence and finite staged sufficiency]
  D --> T
  M --> T
  M --> V[Algorithm safety and all-choice totality]
  T --> V
  T --> K[Translation Checker stage transfer and Tracer refinement]
  V --> K
  C --> E[Replay, RUP and exact encoding refinement]
  M --> E
```

The first substantial case remains **registration closure**, under #39 then
#40. Start with `PlanPairInjective`, graph exact domain/extensionality,
finite enumeration, set/product formation, prefix/append and the finite
injection bound. Reuse pinned MML candidates before authoring equivalents.
Next prove `PlanStateInUniverse`, `TypUniverseExists`,
`PlanStepExistsUnique`, `TypStepInflationaryMonotone`, `PlanTraceUniverse`,
`TypStrictGrowthBound`, `TypClosureTerminatesOrConflicts`, `TypClosureLeast`,
`TypClosureUnique` and `TypSuccessFatalDisjoint`, in that order. The semantic
branch then uses the FOL/guard/obligation/instance lemmas to prove step and
closure soundness, conflict exclusion, known-type soundness and strict
activation. Semantic model existence is not a prerequisite of the purely
finite closure branch. MVM is not a prerequisite of either proof branch.

## Foundation and FOL

[Collection lemmas](foundation/collection_lemmas.miz) use the existing
relations. Proving totality requires constructing an output for every
admissible input, including when the domain is empty.
Pair injectivity and extensionality give exact lookup and operation
uniqueness; separation/replacement and finite induction construct updates,
prefixes and concatenations. Duplicate-removal induction turns the possibly
repeating `fol_finite` witness into `lib_enumerates`; finite pigeonhole proves
length uniqueness and the strict-growth bound. Prove addition by induction
over its existing finite witness before concatenation index arithmetic.

For the [#60 prefix](foundation/collection_lemmas.miz#L74-L113), separate
the old pairs whose keys lie in m, retaining their set coordinates.
Compare this restriction with the [Base witnesses](../tests/parsing/subsettrans/comparison/witnesses.miz).
For equal lengths, take R itself by [FolPrefixAtLength](fol/syntax.miz#L375-L379).
For a shorter prefix, intersect R with m × range(R). An old row supplies its own range witness.
Every retained object comes from R, so the graph hypothesis supplies
set-valued coordinates. For append, use union with an unordered pair (t,t)
twice, first for the new domain and then for the new graph. Intersect a
subset of the successor with the old domain before taking its extrema.
Two append results agree at each old key and at the new key, so graph
extensionality gives uniqueness.
The [examples](foundation/examples.miz) distinguish repeated values in a
sequence from a duplicate-free enumeration. See [Migration](../README.md#migration)
for proof status.

Before transferring these checks to the open declarations, use the
[processor plan](https://github.com/aabaa/mizar-evo/blob/63555d9fd9a39f7dda52fc7112894867665a5e64/doc/design/todo.md#ready-order)
and the [small reproductions](../tests/parsing/subsettrans/finite-data.md#base-witnesses-and-replacement).
For M-DEF, check enumeration membership, equality transfer, range
introduction and the separate status and proof-block controls in the
[correspondence probes](../tests/parsing/subsettrans/finite-data.md#sequence-proofs-and-base-correspondence).
X-REL needs the agreement of the [X-NUM pair](https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/numeric.miz#L4-L7)
with the ordered pair, already expressed by Base's
[FinitePairCorrespondence](https://github.com/aabaa/mizar-evo-base/blob/34f59e1bc38fc75ecb254069abfc86c12578d6de/foundation/src/finite.miz#L5-L9).
Its definition supplies no proof. For S-IMPORT, retry the public interfaces
for relations and `FolSignature` and check the original judgments against
linked dependencies once the Base editions are reconciled. Keep X-STD's [append and lookup proofs](https://github.com/aabaa/mizar-evo/blob/02794a0874988c0421722a3125519c95a45e33f2/doc/design/mizar-core/en/tracer_computability.md#subsettrans-pilot-recheck)
separate from the Rust representation example.

The [collection prefix and singleton proofs](../tests/parsing/subsettrans/offsets.md)
now cover pair inversion, lookup, the successor boundary and PilotZeroGraph.
For [the read after append](../tests/parsing/subsettrans/read.miz) `[] ++ [0]`,
PilotAddZero and PilotAddOffsets construct traces for the offset and length.
For arbitrary b, extend the trace using PilotPush, transport each earlier
step and prove the new one at b using PilotMakeSuccessor. Induction and
uniqueness still need proofs. In any trace for 0 + 0 the two reads at 0 agree. For 0 + 1,
the required successor step from 0 fixes the value at 1. Thus every
candidate result has domain {0} and the append witness's only row.
`PlanGraphExtensional` identifies the graphs. This argument avoids citing
`PlanNaturalAddition` and `PlanConcatExistsUnique`. Proving those general
theorems and admitting `pc_concat` globally require separate arguments.
The [isolated checks](../tests/parsing/subsettrans/finite-data.md#isolated-proof-checks)
do not prove the Formal derivations or representation correspondence. Continue with
[inventory and provider refusal](../tests/parsing/subsettrans/gates.miz)
before transferring any result to the matching or term-table contracts.

Use natural and structural induction from an explicitly selected library
profile. Needed structural induction is on earlier rows of finite FOL/AST
derivations, with witness independence: equal syntax can have repeated or
unused witness rows. No novel induction scheme syntax is authored here.
A reusable predicate-parameter induction theorem requires checked bindings for
the selected library/scheme interface ([Chapter 18 §§18.8–9][templates]);
local finite inductions may proceed once that profile is available. Finite
power-set formation is additionally needed for annotated support saturation.
Neither an arbitrary set enumeration nor mathematical Pick is an executable
primitive by declaration.

For FOL-01 prove constructor disjointness within the tagged syntax, formation
inversion, derivation weakening/concatenation and witness independence.
For the 19 FOL-02 targets use simultaneous term/formula induction at arbitrary
ambient depth. Preserve free IDs, nearest-binder indices, lifting under
binders, exact image contexts and simultaneous noncascading insertion.
Freshness concerns the original body and all retained hypotheses. Alpha
equivalence here preserves free identity; it does not authorize renaming a
source declaration or consumer assignment.

For the 12 FOL-03 targets construct semantic tables at every environment,
including every pushed quantifier stack. Domains are nonempty sets and may
be infinite; finite syntax does not make these tables finite. Set formation
and bounded products/function spaces need actual foundation/library bindings.
`FolInterpretation` is a field carrier; `fol_interpretation(S,M)` supplies
validity, total function tables and exact symbol domains. Prove semantic
existence/uniqueness before FV agreement and substitution. Pull back the
**same** assignment through the simultaneous substitution, then prove
opening and the Tarski quantifier equations. Consequence laws use the same
context/assignment for every premise; inconsistency/vacuity does not establish
a foundation model. The chosen foundation's consistency remains unasserted.

## AST and resolution

[proof_plan_lemmas.miz](source/proof_plan_lemmas.miz) adds child ordering,
resolution uniqueness and selected/error disjointness. Prove every child ID
strictly smaller than its parent from `src_input`/`src_row`/`src_links`, not
from source-span containment. Finite path induction then excludes cycles and
establishes root reachability and lexical-region properties. Unique-parent
and exact table domains are essential; equal node values at different IDs
remain different occurrences. Structural validity says nothing about faithful
source parsing (#15).

Resolution existence needs structural input, `env_environment`, exact syntax
environment agreement, declaration validity and a unique candidate for **each**
reference. Missing/ambiguous/nonlocal references do not get an existence
theorem for successful resolution. Construct the exact reference-domain map;
`env_selected` and graph extensionality give uniqueness. Visibility proofs
follow child slots and item order, preserve sibling formula/proof scopes,
nearest variable shadowing, label conflict rejection, distinct term/citation
roles and explicit public re-export reachability. E1 permits spelling sharing
across those roles only. Complete candidate enumeration must precede a negative
lookup or selected-root claim; equality of spellings never proves identity.

## Registration closure and TR-03 refinement

Freeze S,V,G,R,W and the actual seed F. `TypUniverseExists` constructs
`W × (two positive radixes plus both attribute polarities)` as a finite set.
The exact parallel `typ_step` has a unique next set, contains F and is
monotone in F; it introduces no new term. Trace induction preserves F⊆F_i⊆U.
Each strict round supplies a new fact in U minus F. Selecting one per finitely
many rounds and proving their distinctness yields `TypStrictGrowthBound`;
finite pigeonhole forces a fixed point or fatal conflict. A cutoff is neither.
Inductively include every round in any closed K containing F for leastness;
apply leastness twice for uniqueness. Include initially conflicting F and
the k=0 trace in the success/fatal disjointness argument.

Semantic induction requires justified active registrations, a **common valid
model and assignment**, and truth of every seed fact. Guard/conjunction and
obligation correspondence precede instance/step soundness. Negative attributes
mean actual negation, not absence. Existential registrations supply exact
type inhabitation, never a property of an arbitrary existing term. Conflict
exclusion is conditional on those hypotheses and proves no consistency claim.
Local activation is strictly before the use site; imported visibility and
authenticated correctness receipts are separate inputs.

Use this argument in #56 to prove that #16's finite Algorithms refine
the mathematical closure. The [TR-03 contract](../tracer/resolution-typing.md) requires finite
pair/map projection and update, exact enumeration/cardinality, set equality,
ordinal successor, finite reachability and decidable carrier/scope/typing/origin
tests. Direct imports and actual executable bindings must be checked before
claiming these predicates are callable decisions. See [TR-03 progress](../README.md#reference-generation-and-comparison)
for runtime and binding status.

Annotated closure has universe U × P(K), with K the finite, exact earlier
support-ID universe. Every antecedent support combination must be retained;
unions preserve alternatives and strict earlier order. Prove round existence,
inflationarity, monotonicity, bounded growth, completion-or-conflict and
derivation-relative leastness by the same finite argument, then prove support
soundness at the common assignment. `trc_completed` already ties the exact
seed to all rounds and the final fixed point: do not replace it by arbitrary
saturation. Reuse requires equality of the entire immutable Eligible tuple,
including seed, site, context and assignment identity. Row-wise transitivity
must check each L_k⊆L_d, not just aggregate containment in K. Full guard and
exact inhabitation support feed type queries; `complete=1` is no proof of
completeness. These local refinement obligations belong to #56. They introduce no global
gates or representation redesign.

## Definitions and staged sufficiency

All 15 SRC-04 targets are reused. Prove closure correspondence and old-signature
goal formation before introduction/admissibility. For unary `means`, expand
the function table using the unique typed witness on the declared domain;
off that domain use one fixed element of the nonempty model. For `equals`,
evaluate the old RHS and use its separate result-typing condition (the empty
optional coherence bundle is insufficient). Predicates use old formula truth;
modes use the old full-type extension with exact inhabitation. No choice of
arbitrary unrelated witnesses per parameter is assumed. Prove total table
formation and old-table equality, then mutual old term/formula preservation.
Model expansion followed by reduct preservation proves semantic conservativity
for old closed formulas. The initial old model is conditional, not constructed
from a consistency assertion. Release additionally requires authentic exact
source typing/definedness/proof receipts and visibility/order; the staged
pending route does not produce or reuse an accepted receipt J.

One existing statement is strengthened: `DefOldFormulaPreserved` now requires
`fol_wf_formula(N,G,d,p)` as well as formation in S. `def_reduct` alone preserves
tables, not signature arities. A hand counterexample to the previous statement:
take domain {0}, no functions, one predicate h with empty extension in both
models; give h arity 1 in S and arity 2 in N. Both interpretations and their
reduct are valid. The old closed formula `forall x. not h(x)` is true in S but
ill formed in N, hence cannot satisfy `fol_satisfies` there. The strengthened
statement excludes this case. `PlanOldTermPreserved` has the analogous explicit
formation hypotheses; `TvStageEmbedding` supplies the intended formula
formation edge for genuine extensions. No semantic relation changed.

The unsupported conditional fragment remains planned under
[DEF-OTHERWISE-REQUIRED][otherwise], without new syntax: in a declared domain D,
the explicit residual guard is D minus the union of preceding guards. Prove
structural coverage of D, agreement on every overlap, guarded introduction,
old-model expansion and positive/negative unfolding only within D. Missing
otherwise is refused before publication. Concrete statements await independent
guard/branch/unfolding relations; unconditional `DefDeclaration` does not
encode them. This is a precise interface blocker, not a placeholder axiom,
claim about legacy Mizar or permission to extend S0.

For SRC-06 reuse all 19 current targets, especially
`TrDefinitionTypeSupportBeforeDeclaration`, which already includes transitive
parameter/result/mode-RHS support before the natural frozen declaration event.
Bare builtin support is empty. Declaration-time static support and later
introduction-goal support differ: own correctness goals may occur at or after
declaration and must precede extension. Do not duplicate this helper or move
those goals before declaration.

The [#23 staged argument](soundness.md) needs simultaneous finite-prefix
construction of models and truth of earlier claims. At each event derive four
premise-origin cases: initial background/import, lexical hypothesis, earlier
claim, licensed earlier definition edge. Preserve full lexical C and one
assignment when restricting/lifting contexts; `AssureContextRestriction` is
already the formula restriction target. A missing constructive assignment
restriction/lifting lemma needs exact finite graph domains, common nonempty
domain and agreement on the smaller context. Construct restriction by separation
and extend over finitely many new IDs with one fixed domain element. A term
version follows the same semantic induction as `PlanOldTermPreserved`.

`PlanBoundaryDomain` derives event versus successor-boundary membership from
graph/value/pair/successor definitions. `TrModelPathDef` fixes the **full** path
domain; a recursive model-prefix theorem still needs an independently defined
prefix relation indexed by boundary n≤event_count. Do not assume a completed
path to prove its existence, or restrict F without retaining frozen declaration
snapshots, support and extensions. Planned local conclusion: a valid prefix
through i extends through i+1 by equality at a nonextension event or a genuine
old-model expansion at edge i. All earlier truth is preserved by reducts and
context lifting. The #37 plan identified the missing prefix relation as a #23
statement blocker. An unconstrained invariant would not suffice.

Introduction goals must be true in the old signature **before** expansion.
`AssurePremisesAtEvent` consumes only earlier claims, not its current goal.
`AssurePathBackground` and `TrStagedObligationsSuffice` then connect the path
and claims. Retain STG1 U={0,1,3,5}, event_count=6, boundaries 0..6, edges {2,4},
all prerequisites and four concrete targets. The empty ledger has no events
and boundary {0}; the three-event prefix has boundaries {0,1,2,3} and gains
S1/af only after edge 2. No context/provenance event at terminal boundary is
fabricated. [Existing boundary controls](soundness-stg1.md) remain unchanged.

## Algorithm and checker stages

Reuse all eleven SRC-07 targets plus AC (relative annotation calculus) and AS
(authenticated source composition), as indexed below. Prove finite store
update existence/uniqueness and old-state assignment substitution first.
Preserve A37: valid interpretation is essential to avoid the false-iff-vacuous
universal counterexample. Pick requires a local existential candidate and
correctness for **every** candidate under the same old store. Inspect the
remaining ten targets under their actual guards: `AlgPickPreCorrect` has an
existential truth witness on its RHS, so the invalid-model vacuity used by A37
does not reproduce there. No proof of that statement follows from this check.

Plan continuation correctness for normal, break, continue and return; simulate
the exact control stack and innermost loop exit by finite step induction.
At arbitrary loop cutpoints universally quantify head state, retain invariant,
type/state guards and immutable nested snapshot IDs, restore invariant at break,
and restore/decrease at normal/continue back edges. Break must not assume a
false loop guard. Close/open/substitute using fresh IDs at each binder depth;
do not rewrite historical mutable facts with a new assignment.

For `AlgReferenceTotalSound` prove the four `alg_total` conjuncts directly:
partial/safety; existence of a finite normal return; no given infinite trace;
every reachable no-successor state is a return. Use structural continuation
and genuine-Nat well-founded rank induction, local Pick witnesses, progress
and immutable frame facts. Exclude infinite back-edge descent on a supplied
trace; do not assume a blanket maximal-path or Dependent Choice principle.
Whether any additional foundation principle is required must be justified by
a concrete remaining proof step; no choice-elimination theorem is asserted.
AC needs a defined annotation-derivation relation before an additional formal
statement can be authored. AS needs authenticated source/block/store/static
relations, stage-local prerequisites and assertion-erasure simulations in both
directions. Resolved VC soundness does not supply those missing interfaces.
Semantic all-path totality, computability and runtime completion are distinct.

For #19, #56 must prove three layers. Show each exact local rule implies
P⇒R. Independently establish complete bundle, origin, background, signature,
context and coverage admission. Then derive public validation and normal-return
refinement. Stage-local transfer uses actual S_i,B_i and old-row
formation, never terminal validity pulled backward. Bound alpha equivalence
does not rename free IDs without a justified assignment map. Exact full request,
reference input/output, tool/revision/codec/runtime and returned basis/bytes
must be associated; equal binding stamps alone do not authenticate reuse.
Unknown/failed optional bridge contributes no evidence, while another sound
route may succeed after full admission. Genuine P validity is an independent
premise; production Kernel/evidence assurance remains #7/#25/#26 work.

The separate [evidence plan](proof-plan-evidence.md) covers all nine FOL-04 and
six ASSURE-03 targets, corrected eight Algorithm contracts, local invariants
and the exact countermodel-to-C0 direction requested in comment 7283179783.
No mandatory evidence replay is added to structural translation validation.

## Counterexamples and capability gates

| Audit control | Required hypothesis or separate obligation |
| --- | --- |
| Absent map key vs stored empty; duplicate/hole/junk graph | Exact domain, functional lookup; never default-zero evidence |
| Capture, changed free ID or separate premise closure | Scoped simultaneous substitution, shared assignment and whole-sequent closure |
| Initially opposed facts; dropped hyperedge guard; existential applied to arbitrary t | Conflict refusal, all antecedents, exact inhabitation only |
| False⇒goal with unlicensed false antecedent | Actual premise-origin truth, beyond closed implication validity |
| Later existential registration repairing old declaration | Frozen declaration support strictly earlier; see `TrDefinitionTypeSupportBeforeDeclaration` |
| Old predicate arity changed with empty extension | New formation premise in `DefOldFormulaPreserved` |
| Algorithm A01–A37, including A19/A21/A26/A28/A31–A34/A37 | Old state, exact exits, genuine Nat, all choices, full occurrence/VC/edge coverage and source admission |
| Missing STG1 static-result row, own axiom, future stage or boundary 4 in prefix F3 | Exact U/support and successor-boundary domain; no retroactive introduction |
| Wrong Ok witness, stale request, wrong root polarity/C0 or equality schema bypass | Full result-shape/refinement and exact evidence request, encoding and replay |

Existing parser-free [#20 declaration/stage fixtures](../tests/corpus/resolved.md),
[37 Algorithm groups](source/algorithm-fixtures.md) and evidence regressions
remain controls for future proofs/execution, not evidence of those proofs.
The successful release/model-expansion and STG1 cases are already present;
reuse their actual exact domains rather than adding competing fixture copies.
No tests were promoted to mathematical results.

The plan distinguishes L2 (predicate parentheses at the pinned parser),
O2/L3/L4 (core/set foundation, library and record/set bindings, dependency,
type and proof checking), executable finite decisions and the runtime, codec,
export and authentication requirements for execution and composition. See the
[capability matrix](../tests/capabilities/README.md),
[representation handoff](proof-plan-representations.md) and
[self-review](proof-plan-review.md). The helper statements import definitions only and
are never evidence for a semantic gate. Future proofs must select an
actual checked tool/library profile before treating any statement as proved.
These blockers do not postpone completion of the available mathematical plan
or block unaffected refinement work under #56.

[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[templates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/18.templates.md
[otherwise]: https://github.com/aabaa/mizar-evo/blob/589d2b234e858744c419ffa152bf45c3a57c0aa9/doc/design/task_contracts/en/DEF-OTHERWISE-REQUIRED.md
[types]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/03.type_system.md
[modes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[modules]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/12.modules_and_namespaces.md
[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
