# Reference translation and VC soundness: ASSURE-01/v1

Issue [#23](https://github.com/aabaa/mizar-evo-formal/issues/23), unchanged
specification/tool pin **22d63fd0673b9b00e589ef4c363f67ca350277ec**.
The derivation covers the type-support helper, finite-return corollary,
stage composition and Algorithm-on-path composition. Treat each as a draft
argument. See the [ASSURE-01 progress record](../README.md#proofs-and-evidence)
for the status of the derivations, main targets and dependencies. The
[#23 review](soundness-review.md) records the syntax and integrity checks.

The fragment is exactly SRC-06 S0, its resolved SRC-03/04 staged declarations,
SRC-07 initialized scalar blocks and TR-05's identity profile. No source
syntax, production axioms, host semantics or proof search is introduced.
The Issue comment's SRC-05 assurance follow-up is not selected: that optional
extension keeps its existing targets outside the present S0 milestone.

## Authorities and independent hypotheses

Pinned [Chapters 14][formulas] and [16][proofs] govern formula/proof meaning;
[7][modes], [9][predicates], [10][functors] and [17][registrations] govern
declarations. [Chapter 20][algorithm], especially §§20.1.2–4, 20.2.6,
20.3–5, 20.7.2 and 20.13.3, governs Algorithm behavior.
Proof-block authoring follows [Chapter 15][statements] and §16.2.
The owner-approved predicate-parentheses extension remains unavailable at
this pin; no syntax change or repin bypasses that blocker.

| Hypothesis | Meaning and limit |
| --- | --- |
| Foundation | Set formation/extensionality, pair injectivity, finite ordinals/graphs, semantic-table existence and induction with identified core/library bindings. These mathematical requirements introduce no assumed theorem items. |
| Core/import | Independently justified `typ_core_theory` and exact authenticated import meanings; B is closed in S_0. No consistency or real-foundation model-existence theorem is concluded. |
| Initial model | A particular `fol_models(S_0,M_0,B)` is supplied. Consequence statements can otherwise be vacuous. |
| Request authentication | Exact (F,U,O) corresponds to independently supported records, full contexts, declaration snapshots, events/identities, complete coverage and direct prerequisites. Membership in a caller-supplied set is insufficient evidence. |
| Static authentication | Independently justified typing/definedness under the exact frozen declaration stamp and prerequisite keys. It asserts no pending introduction-goal truth. |
| R validity | Every complete reference row is valid in its actual S_i under B_i, separately from generation/origin admission. |
| P/validation | Actual complete P has stage-local validity and the complete aligned P-to-R basis is sound. [#56 owns transfer and refinement](../docs/roadmap.md#assurance-and-composition). Production Kernel and evidence validity belongs to #7/#25/#26. |
| Source correspondence | Independent AST meaning; text additionally requires faithful source-to-AST. Algorithm claims also require faithful source-to-block/store/initializer correspondence. Structural validation discharges none of these. |

Importing a theorem target does not license its use as a proved fact.
This map reuses #14/#21/#19. The [#37 plan](proof-plan.md) records
the helper interfaces without adding a task queue or dispatch gate.

| Existing targets | Derivation / dependencies |
| --- | --- |
| `TrTranslationExists/Unique`, `TrSourceMeaningExists`, `TrTermMeaningPreserved`, `TrFormulaMeaningPreserved` | Source-occurrence induction, FOL table totality, binding/closing and independent resolution/guard correspondence. |
| `TrSequentClosureCorrect`, `TrTheoremObligationsSuffice`, `TrSourceTheoremSufficiency` | Whole-sequent closure, shared assignment, skeleton and earlier-citation induction. |
| `TrLedgerNoSelfDependency`, `TrSupportTransitive`, `TrDefinitionDeclarationBoundary` | Ordinal order, exact support and every-row ledger. Ordering alone gives no truth. |
| `TrRegistrationConditionalSound`, `TrDefinitionRowsSuffice`, `TrConditionalDefinitionExpansion` | SRC-03 guard/registration soundness; SRC-04 closure/introduction, expansion and old-formula preservation. |
| `TrStagedObligationsSuffice`, `TrStagedClosedClaimSuffices`, `TrStagedSourceClaimSuffices` in [translation_lemmas.miz](source/translation_lemmas.miz) | Simultaneous prefix/model/claim induction below. New type-support, context-restriction and path/premise helpers expose missing steps. |
| `TrComparisonSufficiency`, `TvBasisStageValidityTransfer` | Semantic implication, rule/closure soundness and complete coverage. #56 owns the basis and refinement proofs. `AssureStageComposition` records conditional application. |
| All eleven targets in [algorithm_lemmas.miz](source/algorithm_lemmas.miz) | Store, exit/stack simulation, safety, progress, rank induction and complete VC/package coverage below. |
| AC and AS in [SRC-07](source/algorithms.md#completeness-sufficiency-and-prerequisites) | Relative annotation calculus and authenticated source composition; `AssureAlgorithmOnPath` supplies only resolved semantic composition. |

## S0 correspondence and theorem sufficiency

Induct simultaneously over child-before-parent source occurrences. Variables
read the same resolved declaration ID from the same g; parentheses reuse the
child. Falsum has no truth clause. Equality compares the child domain values,
inequality negates equality; Boolean clauses agree after the induction
hypotheses. Construct tables for every assignment, including false formula
entries by absence. `ModelTraceExists` and `ModelValueExistsUnique` must
justify totality and independence from syntax witnesses.

For a binder list, induct from last entry to first. The source replaces the
declaration occurrence in g and tests its object guard. Translation closes
precisely that free identity and pushes the same value at bound index zero.
Closing correctness and lifting identify body interpretations; other IDs
keep their values. Universal implication and existential conjunction both
retain the guard. Full allocation G includes inner binder IDs; free-variable
agreement proves independence of irrelevant IDs rather than silently removing
them from just one side.

For `tr_sequent(S,G,A,p,q)`, finite conjunction induction gives truth of
AND A exactly when every member holds in **one** g (empty case: true).
Apply implication truth, then close every ID in an exact enumeration of G.
Thus q holds exactly when every G-assignment satisfying A satisfies p.
Premises and goal are never separately closed. Different enumeration ASTs
have this same truth condition. These steps derive
`TrSequentClosureCorrect` after the FOL helper proofs.

For theorem sufficiency, fix a B-model and follow leading `let`/`assume`
steps under arbitrary guarded values/true antecedents. Maintain truth of
active assumptions and established labeled leaves at that assignment.
Resolution permits only earlier visible local labels. Each row contains
exactly its type guards and cited formulas; bundle validity and shared
closure give its goal. Unused assertions retain rows. Reverse skeleton
induction discharges guarded universals and actual antecedents; a
conjunction `thus` proves its left conjunct and leaves its right thesis.
The final `thus` establishes the remaining goal and changes the control
marker to `tr_done`, which differs from truth. Omitted justification retains
its single pending target row. Independent meaning preservation then gives
the AST claim. No production acceptance fact enters this argument.

## Staged origin and model-extension induction

For n=F.event_count there are n **events**, indexed 0..n-1, and n+1
signature/model **boundaries**, indexed 0..n. In the existing relations,
`tr_origin_ledger` gives F.signatures an exact successor-domain graph;
`tr_model_path` gives path the same boundary domain. Obligation IDs U are
a subset of the event domain, and `tr_stage_schedule` puts extension keys
there too. Context/provenance maps have the event domain; premise/side maps
have exactly U. An Algorithm in TR-06 is placed at the earlier ledger's
terminal boundary: `trc_algorithm` requires I.site=F.event_count.

The boundary guarantee follows from the existing well-formed relations.
Unfold `TrModelPathDef` in [staged_origins.miz](source/staged_origins.miz)
to obtain a successor-domain d and `fol_graph(path,d)`. By `FolValueDef`
in [syntax.miz](fol/syntax.miz), `fol_value(path,i,H)` puts the pair (i,H)
in path. The no-junk clause of `FolGraphDef` and injectivity of the existing
set-coded `FolPairDef` give i∈d. `FolSuccessorDef` identifies d with n∪{n}.
Thus neither `AssurePathBackground` nor `AssureAlgorithmOnPath` needs a
duplicate ordinal-membership premise. This informal argument from definitions
requires the [foundation pair facts](../README.md#foundations-and-logic).
It introduces no additional helper target or index representation.
Both targets retain staged-reference, stage-signature, actual path/model
and background premises, and Algorithm composition retains complete VC
validity. Event/declaration/extension/obligation bounds are unchanged.

Let S_i be F.signatures[i] and B_i exactly B plus axioms of edges e<i.
At edge event e the signature is still old S_e; its successor gets the
fresh symbol. Introduction rows precede e. A terminal model cannot justify
the existence of its own predecessors.

The simultaneous invariant at prefix length n, 0≤n≤event_count, is:

1. A finite model graph on boundaries 0..n starts at M_0. Every earlier edge
   has actual introduction truth **before** expansion and an exact
   same-domain reduct satisfying its defining formula afterward.
2. Each M_i models B_i. Old term values/formula truth persist through
   subsequent reducts at corresponding unchanged assignments/stacks.
   Unchanged events preserve the model identically.
3. For every row j<n, every assignment satisfying its **full** C_j makes its
   goal true in M_j. Its premises have actual origin-based truth derivations;
   its exact support retains every premise/direct/stage/transitive key.

These are induction conclusions, not an input origin-success flag.
The base uses only the supplied M_0. Finite graph restriction/extension and
dependent finite recursion are foundation obligations. The helpers in
[soundness_lemmas.miz](soundness_lemmas.miz) state full-path consequences;
path construction uses the same reasoning on a prefix, never a presumed
future path.

At row i=n, fix g satisfying C_i and analyze every premise witness:

| Tag | Actual truth argument |
| --- | --- |
| 0 background | p is in B and closed already in S_0. Initial truth, reduct preservation and closed-formula assignment independence transport it to M_i,g. |
| 1 lexical | p belongs to the actual C_i, true by the chosen g; it is discharged with C_i. |
| 2 earlier claim w | Restrict g to G_w. The rule requires G_w⊆G_i and **all** C_w⊆C_i. Context restriction and reduct preservation make C_w true in M_w. Apply row w's induction hypothesis, preserve its goal forward and enlarge the allocation context. Support is exactly {w} plus that row's full support. |
| 3 definition w | The earlier edge supplies truth of its exact axiom at M_(w+1). Subsequent reducts preserve it to M_i; its full edge support stays attached. |

`AssureContextRestriction` is necessary: existing
`ModelFreeVariableAgreement` compares assignments within one G.
The proposed proof restricts semantic tables along the same assignment restriction,
inducts on syntax, and pairs identical pushed values under quantifiers.
The four origin cases derive `AssurePremisesAtEvent`;
they do not assume its conclusion. Exact witness projection gives all A_i
true. Stage-validity, M_i models B_i and whole-sequent closure give p_i.
Every row is covered, including unused ones.

At declaration d, parameter/result/mode-RHS inhabitation and static support
must already precede d. `tr_type_use` either has empty builtin support or
an exact existential-registration use whose **every** support key is <d.
This derives `TrDefinitionTypeSupportBeforeDeclaration`, including
transitive dependencies. Static support has the same strict boundary.
The declaration's own introduction goals can occur at d or later but <e;
they need not precede d. Their exact owner/old signature and empty lexical
context yield actual old-model goal truth at e from earlier row truth and
reduct preservation. `TrDefinitionRowsSuffice` gives introduction truth.
Static authentication applies under its exact established prerequisites;
the fresh symbol supplies no evidence.

Ordering alone does not establish inhabitation. For each conditional
registration use, its exact closed goal is an earlier row with empty lexical
context. Row truth plus old-formula preservation gives actual goal truth in
the declaration model. SRC-03 obligation/guard correspondence gives
`typ_registration_holds`; an exact existential full-type key supplies a
witness of that full type, never an arbitrary fact about another term.
Induct separately on finite conditional-fact derivations: authenticated seed
facts are true in the same context/assignment, builtin set-to-object uses
core meaning, and each conditional/functorial instance uses its actual
antecedent facts and registration truth. Preserve the union of **all**
selected guard supports, even for extensionally equal facts. This yields
the type guards and declaration inhabitation required above; missing,
later or weaker full-type evidence cannot be repaired by the model extension.

Construct the next model by kind. A predicate receives its old guarded-body
extension. A `means` functor receives each unique typed guarded witness;
an `equals` functor receives its old-term value using the mandatory
result-typing goal even without source coherence. Outside the declared
domain use one fixed element of the nonempty old domain, licensing no
additional source call. A mode receives its inhabited old type extension.
These define total new tables and preserve all old tables/domains. Unique
guarded values do not need an arbitrary family of choices.

Prove reduct preservation by induction on old syntax: variable/stack reads
are unchanged, old function/predicate tables agree, equality/Booleans follow
induction, and quantifiers have identical domains and pushes. These are the
`TrConditionalDefinitionExpansion` and `DefOldFormulaPreserved`
[dependencies](../README.md#source-judgments). They establish B_(e+1) in the next model and finish the prefix
step. Finite iteration yields a model path. Repeating row induction on
**any** such path gives `tr_path_claims`; the path already requires actual
introduction truth. An empty-context final row gives its goal, and
independent meaning preservation gives the AST guarantee at its actual S_i.
[STG1](soundness-stg1.md) instantiates both expansions and exact row domain.

## Algorithm VC sufficiency

Reuse all eleven [SRC-07 targets](../README.md#algorithm-obligations).
`AlgUpdateExists` constructs h by replacing exactly g's x-entry; exact
domain/single-valuedness and v∈domain establish a valid assignment.
For uniqueness, every key equals x or differs from it, so both graphs have
the same values and no junk; pair injectivity and extensionality give h=k.
Neither construction reads the RHS from the updated store.

For `AlgAssignmentPreCorrect`, fresh a ranges over the nonempty domain.
Closing/substitution identify its continuation with g[x↦v]. The antecedent
a=e selects exactly the **old** value of e, supplied uniquely by term
totality. The explicit `fol_interpretation(S,M)` is indispensable:
A37's malformed empty-domain record has no values and makes the successor
universal vacuous while satisfaction fails. For `AlgPickPreCorrect`,
the existential supplies a satisfying extension f of **old** g, and the
universal supplies continuation truth after **every** permitted x-update.
Fresh a is immutable and absent from G. Main sufficiency has a valid model
via `fol_models`; no malformed-record shortcut supplies progress.

Strengthen induction to a command with three continuations (normal n,
break b, continue d), return contract and assertion safety. For every valid
initial store satisfying w, simulate all finite traces and establish the
appropriate condition at each exit. Induct on the VC derivation:

| Command/exit | Simulation / required VC |
| --- | --- |
| Skip, assignment, Pick | Normal n; updates additionally restore state_guard. Pick existence excludes its empty-choice failure. |
| Assert p | w includes p before use, excluding every reachable AssertError even when it discards a stack. |
| Return e | Substitution for fresh result ID establishes `alg_post`; the entire stack is discarded. |
| Fail | Partial mode permits explicit failure/divergence. Total syntax excludes fail, even in dead branches. |
| Sequence, branch | First child's normal continuation is the second child's w; selected branch starts. All child side goals survive, including unreachable children. |
| Normal/continue at loop | Unwind intervening command frames, restore J and revisit the innermost head. Ranked cases also establish Nat(t_new) and t_new<z. |
| Break at loop | Consume nearest loop, restore J and outer n; require neither not-guard nor decrease. |
| Return/fail/AssertError in body | Discard complete stack. Return has its contract; failure is partial only; assertion error is excluded by safety. |

`AlgImmutableFrame` follows trace induction: all writes target W, other
steps preserve the store, and unwinding only changes control. This protects
fresh snapshots outside W. `AlgScopedExit` needs flow/stack induction,
including dead syntax; `alg_body` excludes outer fallthrough/unscoped
jumps. Formed stores, term totality and every-choice Pick existence prove
progress at active commands; a return tag alone does not.

For each loop w=J=T∧I. Exit/body VCs quantify over **every** head store.
At false guard use exit n; at true guard use body w. Finite traversal
induction follows encountered cutpoints and child simulation. Mutable entry
facts absent from J do not persist. Nested loops use child derivations in
extended immutable-snapshot contexts; every child side goal stays global.
This yields `AlgReferencePartialSound`, including assertion safety on every
finite prefix. `AlgNormalReturnContract` unfolds `alg_partial`; its
derivation depends explicitly on that partial soundness theorem.

In total mode snapshot z holds the old head t. Nat VC plus `alg_nat_model`
identify its value with a unique **actual natural ordinal**. Every normal,
back-edge or continue restores J and strictly decreases that ordinal; break
exits without a decrease requirement. Combine well-founded rank induction
with structural/derivation induction: every body segment, including nested
loops, terminates or escapes, and iterations cannot continue infinitely.
Finite administrative stack steps cannot cause divergence. A declared rank
without its VCs and genuine Nat interpretation proves nothing.

Plan the four conjuncts of the existing `AlgTotalDef` directly:

1. Partial correctness and assertion safety follow from the finite-prefix
   argument for `AlgReferencePartialSound` above.
2. Construct a finite normal-return trace by structural/VC-derivation
   induction and well-founded rank induction at loops. At a Pick use its
   local existential witness, then the every-choice continuation premise;
   compose the finitely many child traces. Nested loops use their induction
   hypotheses, and normal/back-edge/continue iterations use strict decrease
   of the genuine Nat rank. Break and return use their distinct exits.
   This targets the explicit `ex h,v ... alg_returns` conjunct without
   first asserting existence of a general maximal path.
3. Exclude `alg_infinite` by reasoning about any **given** infinite trace.
   Structural/rank induction rules out an infinite child segment, infinite
   loop iteration sequence and infinite administrative unwinding. Snapshots
   and frame preservation retain the old rank; every permitted Pick choice
   has the required continuation. Constructing a new infinite path from
   progress is not a step of this argument.
4. For any reachable configuration with no successor, finite-prefix safety,
   all-choice progress and scoped-exit/return correspondence show that it
   is a normal return. Rule out failure, AssertError, unscoped exits and
   stuck evaluation using the total-mode syntax, VCs and valid-store/model
   hypotheses, rather than merely recognizing a terminal tag.

This induction plan alone cannot establish elimination of choice. It
requires neither a general maximal-path existence/decomposition theorem
nor Dependent Choice as a premise. Add a foundation principle only if a
concrete proof step demonstrably needs it. See [proofs and evidence](../README.md#proofs-and-evidence)
for proof status and the scope of the completed #37 planning milestone.
Use the [inventory](proof-plan-inventory.md) for the #23 VC
soundness proof and #39 for reusable foundation lemmas. Representation
abstraction review belongs to #38. The proof requires genuine Nat
interpretation, immutable snapshots, every-choice progress and assertion safety.
Bounded runs supply none of these universal results. Primitive/Pick
computability and resource-bounded runtime completion remain separate.

`AlgPackageCoversAll` projects T=Q∪range(V); subset validity gives all Q
and every closed earlier ledger row. This proves no antecedent truth;
staged sufficiency is separately needed. Generation existence follows
command-tree induction with fresh IDs and finite unions. AC follows the
same rules in both directions, retaining globally required annotation
checks. There is no unrestricted semantic completeness claim for arbitrary
programs or chosen invariants.

## Conditional comparison and source composition

At each event aligned schedules give actual S_i and identical licensed B_i.
Complete TR-05 basis plus old-stage closure/local-rule soundness gives
B_i |= closed(P_i) -> closed(R_i). Separately supplied P stage-validity
then gives R stage-validity by semantic modus ponens. In weakening,
A_P⊆A_R∪B⊆A_R∪B_i, so the **same** g in a B_i-model satisfies A_P;
identity/alpha or immediate conjunction projection supplies the R goal.
No production-only axiom is admitted. This is the argument for
`TvBasisStageValidityTransfer`, a rule, basis and refinement obligation
for #56. `AssureStageComposition` records its application to
`TrStagedObligationsSuffice` with all independent hypotheses retained.

Terminal `tr_valid_bundle` cannot replace P stage-validity. Pullback needs
every relevant old model to extend through the intervening edges while
preserving theory: precisely the coverage result whose introduction
conditions are being established. Prematurely using it would be circular.
The [#19 mixed-stage controls](../tests/tracer/validation.md#stage-local-transfer-expectations)
remain: separately justified stage-valid P transfers; future symbols and
own/premature axioms fail. STG1/ASSOC association supplies no logical truth.

For an Algorithm at boundary i, including i=F.event_count, use actual path
M_i and B_i. The [boundary controls](soundness-stg1.md#boundary-controls)
include an empty earlier ledger and a terminal boundary after extension.
Independently establish
validity of **all** Q at this stage, including child/rank/return/side VCs;
earlier prerequisite rows use their own stages. `AssurePathBackground`
gives M_i models B_i; `AssureAlgorithmOnPath` then applies existing
partial/total sufficiency. Q validity is explicitly retained, never
manufactured by `alg_package` shape or Tracer association.
AS additionally needs authenticated exact source/block/H/store/initializer,
immutable IDs, types/definedness/direct support and source transition/contract
correspondence. Transfer safety/return through that correspondence.
Assertion erasure projects safe annotated traces with assertion checks as
stuttering steps; universal safety/totality also need runtime traces lifted
back. See [proof status](../README.md#proofs-and-evidence) for this two-way simulation. Text assurance additionally
retains faithful source-to-AST. These are separate hypotheses/blockers,
never production-acceptance axioms.

[formulas]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/14.formulas.md
[proofs]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[statements]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[modes]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/07.modes.md
[predicates]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/09.predicates.md
[functors]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/10.functors.md
[registrations]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[algorithm]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
