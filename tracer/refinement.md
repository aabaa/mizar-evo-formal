# Conditional Tracer and Translation Checker refinement

**ASSURE-02/v1**, originating in Issue [#24](https://github.com/aabaa/mizar-evo-formal/issues/24),
including [the success-payload follow-up](https://github.com/aabaa/mizar-evo-formal/issues/24#issuecomment-7283178720).
The contracts, invariants, helper statements and stage-transfer derivations
specify what [#56](https://github.com/aabaa/mizar-evo-formal/issues/56)
must prove. The [ASSURE-02 progress record](../README.md#proofs-and-evidence)
tracks the handoff, checks and proof status. See the [original review](refinement-review.md)
and [continuation review](proof-continuation-review.md) for observations
at their respective revisions.

The specification/tool pin remains `22d63fd0673b9b00e589ef4c363f67ca350277ec`.
Supported inputs remain TR-03–06: unresolved S0 ASTs, the separate reviewed
resolved registration/definition records, and initialized scalar Algorithm
blocks. [Chapters 4][s04], [15][s15] and [16][s16] govern scope, proof contexts
and citations; [Chapter 17][s17] governs registrations; [Chapter 20][s20]
§§20.1–5/20.7–9/20.13 governs Algorithm contracts, collection iteration,
partial correctness, termination and runtime boundaries. Independent
[mathematical judgments](../formal/README.md) retain their authority; neither
Rust behavior nor these Algorithm bodies define their meaning. E1 retains
its separately documented owner overlay; D2 and other unsupported fragments
are unchanged. SRC-05 remains a future separately scoped extension, with
its registered completeness/substitution/type-evidence obligations retained.

## Result contracts at actual callers

For each normally returned `set` result, `trc_outcome(z)` now requires the
exact `lib_ok(x)` representation or `trc_error(tag,detail)` with one of the
five existing error tags. `lib_ok(x)=Pair(2,x)` and
`trc_error(t,d)=Pair(3,Pair(t,d))`; this does not introduce a wire format.
Every success implication tests `trc_left(result)=fol_two` and establishes
the required payload shape **and** its advertised relation. It never tests
only `result=lib_ok(the_expected_payload)` as an antecedent. That weaker
statement admits arbitrary different success values vacuously.

`tv_outcome(z,binding)` separately requires
`tv_result(tag,binding,detail)=Pair(tag,Pair(binding,detail))` with a known
TV tag. **TV success is zero**, also the malformed projection fallback:
`trc_left(fol_zero)=tv_validated` is insufficient. Both public TV contracts
require the full constructor, exact expected binding, authenticated complete
request stamp and the sound-basis target. No process failure is a semantic
TV outcome. The [representation controls](../tests/tracer/refinement.miz)
include malformed success, unknown error, extra/missing payload and wrong
binding, plus missing-fact and empty-requirement cases.

| Caller / callee boundary | Required normal-success information |
| --- | --- |
| `trc_resolve` → validate/environment/ancestry/scopes | Validation is exactly `lib_ok(0)` and `src_s0_input`; environment enumerates exactly accessible public identities; ancestry equals `env_descendant` restricted to actual node IDs, with no surplus pairs or malformed entries; scope rows equal role/scope/visibility judgments. Resolution returns the complete `env_resolution` graph. |
| `trc_expressions` → `trc_s0_types` | Exact term and guard graphs on the term occurrence domain, `tr_typed_term`, and one binder-ID allocation. Expressions return `(G,(T,guards))` with `tr_translation`, exact guard domain and each bare-object guard. |
| Closure → requirements/instances/step/conflict | Exact required fact set; all and only finite instance rows; exact parallel round; conflict Boolean equivalence. Successful ordinary closure refines `typ_closure`, not an arbitrary fixed point. |
| Conditional closure/type query → choices/table/support | `trc_support_choice` retains all unions of one support per required fact; `trc_completed` binds exact initial facts and rounds; `trc_type_answers` retains all full-guard/full-inhabitation combinations. Table rows individually establish `tr_registration_use`. Support success establishes exact `tr_support` and row-wise earlier/transitive support. |
| `trc_prepare_types` / `trc_query_type` | Preparation returns exactly `(X,facts)` with `trc_eligible(X,X,authenticated,facts)`; queries retain exact X=Y, seeds, site/context/assignment, table and all checked alternatives. Queries never re-saturate. |
| FOL clients → close/open/substitute/close-all/sequent/binders | Exact `fol_close`, `fol_open`, `fol_subst`, `tr_close`, `tr_sequent`, `tr_bind_list` relations. Whole implication closes under one shared assignment. |
| Declaration/registration clients → goals/domain/axiom/candidate/use | Actual returned formulas/maps satisfy `typ_conjunction`, `typ_guard`, `typ_obligation`, `def_domain`, `tr_definition_goals`, `def_axiom`, introduction/use respectively. Candidate/use return exactly the supplied `(a,K)` on every success. No evidence/release is generated. |
| S0/resolved public generation | Typed complete payloads, exact independent input and request association, complete independent row domain, all per-theorem projections, staged admission and closed bundle. `trc_resolved_rows` retains registration events union every extension's own goal IDs; each registration row has `typ_obligation` for the supplied registration, its declaration/event signature, empty context and exact owned origin. |
| Recursive Algorithm builder → emit/children | Exact `trc_alg_emission` and `trc_alg_node` on the constructed subtree: chosen-enumeration sequents, actual child derivation indices/continuations/snapshots, direct/stage/transitive support and premise origins. Preserve old work and monotone used IDs. Fresh returns the least unused natural. |
| Algorithm public generation | Exact retained input/tree inventory, source/node domains and unique occurrences, bijective node-to-derivation indices, exact root/loop rule sequents and child witnesses, `alg_reference_vcs`, exact formula range and unchanged earlier closed ledger. Equal formulas retain distinct occurrence records. |
| TV public comparison | Exact canonical result, expected binding, request_identity=expected.source_request, complete request and independent input stamps; reference association and admitted/aligned basis. Algorithm comparison retains its actual generation stamp, exact per-VC metadata, both closed sequents, local rule and earlier basis. |

Two deliberately limited interfaces remain explicit. `trc_rewrite` is an
internal raw traversal with a **shape-only** contract; its clients MUST use
the independently checked close/open/substitution wrappers before inferring
any semantic relation. A malformed raw success cannot pass those relation
gates. Callers' semantic postconditions assume neither strong general traversal
refinement nor termination. See [proof status](../README.md#proofs-and-evidence).
`tv_reference` promises a Boolean and, on true, `tv_reference_input`: necessary
reference shape plus the actual independent S0 or resolved input stamp in
authenticated. The resolved stamp retains the actual enumerations and failed
set used by the body. Whole independent input/output generation replay and
symbol/free origin association remain mandatory in its body; the necessary
predicate is not a replacement for replay or external invocation association.

The round-1 ancestry correction leaves independent `env_descendant` unchanged:
its singleton path witnesses reflexivity at every set, including off-node IDs.
The finite Algorithm relation and scope precondition restrict both endpoints
to `trc_keys(N)` and separately exclude malformed surplus entries. The
five-node control exhibits a finite satisfying relation and the excluded
off-node `(5,5)` witness. No source-scope rule is changed.

Resolved registration correspondence must survive every call boundary:
`trc_registration_goal` supplies `typ_obligation`; goal/owner construction
retains that formula and the supplied declaration position; `trc_obligation`
preserves the exact formula in its returned row; `trc_resolved_obligations`
exposes `trc_resolved_rows` on success. The resolved branch of
`tv_reference_shape` retains the same predicate, so `tv_reference` and
`tv_check` carry both registration-goal correspondence and exact row-domain
coverage to their callers. `tr_staged_reference` remains independent staged
admission and definition introduction; it does not determine an otherwise
unused registration's goal. Refinement must preserve this correspondence
through finite goal and row construction. The positive, wrong-goal, missing-row and surplus-row controls specify mathematical
expectations for that argument.

These are normal-return obligations under the stated helper preconditions
and actual executable-library refinement. They give no runtime guarantees.
See [contract and proof status](../README.md#proofs-and-evidence). Strengthened finite preconditions apply to raw helpers:
reachability takes a well-formed finite edge relation; ancestry takes a
structural S0 tree; scope construction takes its exact ancestry; requirements
and instances take formed finite type/database data. Definition-domain and
binder helpers expose their declaration/context/source preconditions.
Callers must discharge them, rather than infer decidability or totality from
an existential mathematical predicate. No routine gains `terminating` or
promotion to a first-class functor.

## Round-2 exact correspondence and proof boundary

The [owner correction](https://github.com/aabaa/mizar-evo-formal/pull/55#issuecomment-7295495742)
changes statements, not Algorithm bodies or the independent calculus.
`trc_alg_emission` binds the actual (path,rule), allocation, premises, chosen
sequence, goal, closed formula, slot origins and direct/stage/transitive
support. `trc_enumerated_sequent` specializes the existing `tr_conjunction`
witness to that sequence, including repeated slots; `trc_sequent` exposes it.
`trc_alg_node` binds each node's `alg_vc_row` and `alg_vc_step` at its actual
index. `trc_alg_link` binds compound-rule prior witnesses to exact path-indexed
children, their earlier indices, allocations, continuations, routes and loop
stacks. The compound formulas and auxiliary union use those same children.
`trc_alg_loop` shares the calculus's body/snapshot witnesses with exit rule 1,
preservation rule 2, and Nat rule 3 precisely when measured. The root uses
rule 0 and the last derivation index. The index map is a bijection onto the
whole derivation domain: equal commands/formulas never collapse occurrences.
The exact VC ID domain, formula range, input source graph and earlier closed
ledger remain separate requirements. No production WP layout is invented.

Emit/build require the independently supplied direct map to be a finite
graph, as already checked by the public entry, so an ambiguous raw lookup
cannot masquerade as an empty direct requirement. Build also requires the
live allocation and result ID in the used pool.

The [#56 proof obligations](../README.md#proofs-and-evidence) include
recursive preservation and refinement. The local hypotheses require
a valid existing derivation prefix and an
injective old-node/index map onto that prefix; exact node/link and emitted-row
relations on the already built forest; fresh subtree paths/VC IDs disjoint
from old work; well-formed actual command/continuations; and a used-ID pool
containing all initial variables, result and all reserved Pick binders plus
every earlier allocation. Siblings thread this pool and append derivations;
each new fresh ID is the least outside the incoming pool. Loop frames retain
their immutable singleton snapshot (or empty head), and body construction
pushes that exact frame and pops it without changing outer continuations.
Prove each returned subtree satisfies `trc_alg_node` at every path, preserves
all old rows and these prefix/allocation invariants, then prove root emission
and final inventory compose to `trc_alg_reference`. The public and subtree
contracts state necessary output relations; they do not discharge these
hypotheses or their preservation. Global freshness/history and the actual
primitive bindings require separate proofs.

`tv_reference_input` deliberately states necessary input admission, rather
than pretending to characterize generation execution. Full refinement must
add an exact input/output generation derivation relation: the S0 structural
translation and row-building derivation for the supplied inputs, or the
resolved finite goal/owner/row construction using the actual enumerations
and failed set, with the returned output exactly the compared output. Such
a relation must preserve all intermediate independent judgments and selected
enumerations, not assert an opaque success bit. Refinement must relate those derivations
to the existing replay calls. No Algorithm is called from a
mathematical predicate and no invented returns predicate is used. Successful
ordinary and Algorithm comparisons now expose source_request equality and
both enclosing and actual generation input stamps. External immutable whole
invocation association is still required. No stamp proves bytes, invocation
correctness or actual P validity.

[Ten hand-reasoned controls](../tests/tracer/refinement.md) give the intended
loop mapping, same-domain/range swap, wrong direct/support/occurrence,
equal-formula distinct occurrences, measured snapshot and source-request/
missing-independent-authentication cases. They include otherwise well-shaped
references. These substitution arguments supply no proof of refinement.

## Proof slices and dependencies

[Supporting statements](../formal/refinement_lemmas.miz) fill only missing
representation, support and Algorithm-composition interfaces. Resolution
uniqueness reuses `EnvResolutionDeterministic`; ordinary closure reuses the
19 [SRC-03 targets](../formal/source/type_registration_lemmas.miz), owned by
#40. [#37](../README.md#proofs-and-evidence) closed as a
[draft milestone](../docs/migration-assurance.md#continuation-and-release)
after delivering the [target inventory](../formal/proof-plan-inventory.md).
The inventory adds no axioms and discharges no proof obligations. Refinement
requires the [foundational and FOL proofs](../README.md#foundations-and-logic)
assigned to #39.
The [Checker targets](../formal/validation_lemmas.miz)
include helpers for consequence modus ponens and closed rows. The
stage-transfer derivations retain the source, VC and soundness hypotheses.

| Slice | Inductive invariant / argument | [Proof dependencies](../README.md#proofs-and-evidence) |
| --- | --- | --- |
| AST bytes/tree | Slice prefix: `i=l+j`, compared offsets for every k<j, ordinal bounds. Row validation plus earlier child indices/one parent gives the unique rooted tree. Diagnostics/recovery never disappear. | Finite byte/sequence cardinality, addition, tags/pairs; src_s0 gate decidability/refinement. Lexer/parser proof is separate. |
| Reachability/scope/resolution | Seen is reachable and contains roots; every strict round adds an element of finite M. Induct on unique child paths and ordered statement prefixes. D stores exactly declarations and visible regions; candidate scan is role-directed, excludes strictly inner scopes and counts distinct identities. R covers exactly processed references, each uniquely selected. | #39 finite graphs/path induction and existing SRC-02 determinacy/visibility expectations; finite carrier/library bindings. Same-role conflicts and unsupported nonlocal citations stay separate. |
| Ordinary Cluster | Trace invariant from original F to current H, inflationarity and exact round equivalence via instances/requirements. At fixed point obtain `typ_closure`; at conflict obtain the existing fatal relation. Strict growth consumes a new element of `typ_universe`. | #40 TypInstanceSound/TypStepSound/UniverseExists/StrictGrowthBound/ClosureTerminatesOrConflicts/Least/Unique/Sound. Semantic soundness needs a common interpretation/assignment, justified initial facts and active registrations. |
| Annotated Cluster | Exact-round prefix from initial; previous rounds are clear and strict. `trc_choices` invariant covers precisely one support for each processed antecedent; union preserves all alternatives. At fixed point append the final clear check. Serialize each round's new facts to a finite propagation derivation, and induct on any such derivation for relevant completeness. | `RefineEmptyChoice`, `RefineCompletedFacts`, `RefineSupportBound`; finite products/powersets and #39/#40. J is the union of finite seed and E supports, so the universe is plain facts × powerset(J); strict rounds are bounded there. Common-model truth is separate from metadata support. |
| Binding/FOL | Structural induction over finite FOL trees; depth increases only under quantifiers, replacement is shifted before insertion and never rewritten twice. Binder fold runs right to left. Universal closure removes one least remaining ID; sequent conjunction covers exactly its independent enumeration. | Existing FOL-02 existence/uniqueness/capture and FOL-03 substitution/closing semantics, #39 finite folds/induction. Raw traversal success alone supplies none of these. |
| S0 obligation generation | Induct on the AST postorder for expressions, theorem/step prefixes for obligations. Residual follows `tr_skeleton_step`; lexical assumptions/guards and labels reset per proof block. Each selected earlier claim carries its transitive support, all leaves remain in O/Q, each theorem projection equals `tr_theorem`. | SRC-06 translation uniqueness/meaning/closure; finite graph/domain proofs and prefix composition. `tr_staged_reference` is full admission, not merely support bookkeeping. |
| Algorithm VCs | Structural induction on command occurrences, then derivation prefix. Every child is visited, including dead syntax. Sequence threads suffix WP; siblings thread global used IDs. Assignment/Pick preserve old-state replacement; nested heads push/pop immutable snapshots and innermost break/continue targets. Keep separate occurrence, edge, rule and formula domains. | Existing `alg_vc_step`/`alg_reference_vcs` and #21/#23 targets, fresh-ID/leastness, capture avoidance and state/path/source correspondence; finite witnesses for existential gates. Semantic all-choice termination is #23, not completion of the generator. |
| Checker | Finite basis prefix covers exactly the first ordinal row IDs and exact P/R pairs with a successful local rule. Final admission/basis gate preserves complete same-ID coverage and stage/context/assignment identity. See the three layers below. | Existing TvGoalRuleSound/LocalRuleSound/BasisSufficient/Stage* targets plus Algorithm stage transfer. No #25 replay dependency. |

Success soundness, relevant completeness, generator termination and justified
fatal/error classification are separate proof obligations. In `trc_closure`
only, its closure-conflict `trc_typing_error(H)` now requires
`typ_fatal(S,V,G,R,W,F,H)` for the exact seed/database, hence an exact trace
with no earlier conflict and a reachable first conflict state. Reuse #40's
`TypClosureTerminatesOrConflicts`, `TypSuccessFatalDisjoint`,
`TypCommonModelExcludesFatal` and trace/growth helpers; no new theorem family
or claim about all typing errors is added. Conditional semantic exclusion of
fatal needs justified registrations and a common valid model/assignment.
Conditional conflicts may Block even when their support combinations could
be separately inconsistent. Completeness is relative to finite supported
propagation and conflict-free completion, not all FOL consequences or
acceptance of every valid source input. Ordinary/annotated mathematical
termination bounds assume terminating exact primitives and finite iteration;
resource budgets, memory exhaustion, codec failure and actual runtime return
remain separate. Unsupported, Blocked and incomplete/resource-failed invocation
are not invalidity witnesses. No budget exhaustion proves semantic divergence.

## Context domain and the three Checker layers

`trc_s0_context` now states exact active lexical assumptions and all earlier
let guards at **obligation rows**, using independent source child positions.
`trc_s0_reference` retains this relation at each row, full `tr_translation`,
whole-bundle and per-theorem coverage. Non-obligation entries initialized to
`(G,{})` are **unavailable as semantic context information**, even when the
same bytes could represent a genuinely empty lexical context. They are not
a full source-context map. The S0 generator's typing path uses independently
resolved binders, not F.contexts; the Checker rule loop reads actual rows and
the origin ledger reads earlier obligation rows. Generic identity comparison
of the whole context graph authenticates no lexical meaning of placeholders.
The separate resolved-record/type-query interface requires independently
justified site contexts and authenticated seeds; it must never infer those
from a non-obligation S0 placeholder. Extending that use requires a reviewed
complete context construction. No such extension is added here.

**Layer L, logical rules:** locally nameless bound alpha-equivalence is literal
FOL identity, not free-ID renaming. Identity and either immediate conjunction
projection give p⇒r at one assignment. If H is true and every production
premise A lies in H or justified closed B, A is true too. Thus the whole
production sequent implies the whole reference sequent. Use
`TrSequentClosureCorrect` and the FOL consequence laws; never close premises
and goal under different assignments. No recursive normalization, split/merge,
auxiliary-symbol correspondence or arbitrary equivalence is implemented.

**Layer A, admission/correspondence:** each bundle independently establishes
its origin ledger and licensed extension schedule, initial B is closed in
S0, every row has its old-stage signature/context, and coverage is exact.
Complete symbol/free identity maps and shared assignments are independently
justified. Align full lexical contexts independently from selected premise
sets. Replay generation associates complete independent inputs and outputs;
actual P completeness remains an external export/authentication premise.
A stamp, matching binding, pair basis or equal formula range does not prove
this association. No P metadata is reconstructed from R.

**Layer V, composition:** public normal-success refinement combines L and A
with all-row coverage into `tv_basis`. Terminal `tr_sufficient` is distinct
from stage transfer. At actual row i, recover `tv_local_rule(S_i,B_i,...)`
using old-stage well-formedness and B0⊆B_i. Only e<i extensions enter B_i;
initial B cannot contain future symbols. The new
`TvStageClosedRowTransfer` draft body applies this rule and consequence
modus ponens to actual old-stage sequents. The drafted
`TvBasisStageValidityTransfer` body selects the same-ID production row,
transfers exact schedule/background data, obtains reference closure in S_i,
and applies the helper. It never pulls terminal validity backward.
This requires `TvStageEmbedding` and the background, closure and rule lemmas.
See [stage-transfer proof status](../README.md#proofs-and-evidence).
#23's `AssureStageComposition` then retains its independent core/static/model
and source-meaning assumptions.

Algorithm comparison retains its narrow `C.correspondence=R.work.nodes`
profile, including reference WP layout/order and fresh numbering. The new
`trc_alg_basis` records both exact closed VC sequents and all metadata.
`RefineAlgorithmStageTransfer` states separate earlier stage transfer and
current VC sufficiency at the actual Algorithm boundary; validity of actual
production VCs there remains a premise. Source/state/path correspondence is
not inferred from this conservative formula/derivation identity. Differing
partitions still report Unsupported with missing/extra inventories. A future
extension requires independently justified identities and checked group
implication/coverage, rather than forcing real P to mimic reference WP.

There is no optional evidence route in these algorithms. A future bridge
needs #7/#25 sound checking before that route supplies credit; failed search
cannot fabricate success, and another independently sound route may succeed
when all global admission gates hold. Globally incomplete/process-failed
execution supplies no semantic outcome.

## Conditional transfer and activation

Assume a faithful supported input AST or independently justified resolved
block, exact input transport, authentic source/static/core/context and export
bindings, and implementations of primitives/gates refining their mathematical
relations. A **checked normal-return refinement proof** would transfer
these contracts to the actual algorithms. Exact immutable association must
bind the entire C, both P/R, independent input/output, B, identity/context/
assignment maps, expected binding, tool revisions, invoking runtime/codec and
complete returned bytes. Same-binding/different-request reuse is refused by
that whole-invocation premise, not by echoed binding equality. Hashes/stamps
alone are not an authentication mechanism.

With separately established actual P stage validity, sound Checker transfer
and #23 reference sufficiency would yield the supported AST guarantee.
No production Kernel proof is a premise of the translation-refinement proof;
its role is a separate possible justification of actual P validity (#7/#25/#26).
Exact host byte transport, runtime refinement, source-to-block authenticity
and source-text-to-AST correctness (#15) are distinct assumptions. No parsing,
source-text, whole-system or original-theorem soundness is claimed here.

Activation requires authored grammar, actual imports/core/library/type/proof
checking and executable finite decisions, followed by H1 runtime/codec and
H2 genuine complete export for paired execution. Mathematical proofs need
no MVM but do require grammar, library and proof dependencies. Retain
[T01–T34](../tests/tracer/algorithm-obligations.md) and
[A01–A37](../formal/source/algorithm-fixtures.md) with their expectations
and SRC-07 targets, including A37's interpretation hypothesis. Existing S0,
closure, ASSOC/STG1 and [Checker comparisons](../tests/tracer/validation.md) serve as regression controls.
See [execution status](../README.md#reference-generation-and-comparison). New representation controls are
proof counterexamples, not a testing quota.

Once activated, use the existing corpus to measure generation, final gates,
reference replay, admission/alignment/rules and separate stage/support work;
include formula/occurrence/dependency scaling, allocations and cold/warm/edit
cost. Caching, DAGs, memoization, monotone allocation and incremental reuse
require measured need plus proved identity/renaming/invalidation refinement.
No optimization, new process infrastructure or benchmark threshold is added.

[s04]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/04.variables_and_constants.md
[s17]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/17.clusters_and_registrations.md
[s15]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/15.statements.md
[s16]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/16.theorems_and_proofs.md
[s20]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
