# ASSURE-03/v1 success-contract review

Owner F1/F2 correction for [PR #53](https://github.com/aabaa/mizar-evo-formal/pull/53#issuecomment-7283153327),
relative to `9cb5b66f936e8890e358a521a606f3e2ae875900`. All contracts below
are **draft normal-return refinement obligations**. See [proof and execution status](../README.md#proofs-and-evidence).
The independent FOL-04 rules, encoding and composition definitions are unchanged.

## Tags, projections and representation boundary

[LibOkDef/LibErrDef](../formal/foundation/collections.miz) define
`lib_ok(w) = fol_pair(fol_two,w)` and `lib_err(e) = fol_pair(fol_three,e)`.
[FolPairDef](../formal/fol/syntax.miz) is the ordinary Kuratowski set pair.
[TrcLeftDef/TrcRightDef](../tracer/values.miz) project pairs and default to
zero on nonpairs. Under the [foundation assumptions](../README.md#foundations-and-logic) (pair injectivity,
projection uniqueness and distinct zero/two/three), `trc_left(r)=fol_two`
therefore implies `r=lib_ok(trc_right(r))`: a nonpair has left zero; a pair
with left two has exactly that Ok form. Err has left three, even when its
detail says resource kind two. A raw two is not Ok. This is an informal
derivation from definitions, not a new native tag primitive or a proved lemma.
It applies to every tag-only call site in the table below; the callee's
arbitrary-witness implication must then supply the relevant payload facts.

The [pinned Chapter 5, §§5.3/5.8][structures] provides structure predicates,
field guards and constructor typing/projection axioms. It does **not** make
every structure automatically a set, or supply this project's lossless record
representation. `EcEncodingWork`, `EcRequest`, `EcSatPayload` and `FolSignature`
require the documented O2/L3/L4 record/set boundary to be resolved before type
checking or execution. In particular `lib_ok(W)`, `fol_pair(id,W)`, `w=W`,
payload type tests and `as EcEncodingWork` bindings do not prove such an
embedding. The new existential `ex W being EcEncodingWork st w=W & ...`
requires an actual work value; it does not assume all sets are works or
invent a coercion/representation theorem. A sound, realizable binding must
establish both construction into sets and recovery with the same fields.
Until then even intended record witnesses below are conditional at that
boundary, not evidence that an antecedent is reachable in a checked model.

[Chapter 20, §§20.4/20.7/20.8/20.13][algorithms] and [Appendix A][grammar]
authorize quantified predicates, `ensures` and partial recursive Algorithms.
Result predicates keep quantification outside Algorithm control-flow scopes;
ordinary predicate parentheses retain the existing pending authoring exception.
No operational `returns` predicate, terminating promotion or certified decision
primitive is added. Normal return also includes Err; logical success is only
Ok with its required witness. Divergence, runtime failure, timeout, incomplete
execution or malformed/truncated bytes produce no logical success. Neither a
contract nor a tag authenticates an actual invocation or returned bytes.

## All eight routines and consumed facts

| Routine | Success contract and caller consumption | Refinement requirements |
| --- | --- | --- |
| `ec_ordered` | Every `Ok(U)` requires `rup_ordered(V,M,C,H,U)`. `ec_rup` inserts exactly this U into its Add witness. That relation already includes U's complete sequence shape, initial negation, each unit and final conflict. | Prove loop/trail invariants, finite decisions and projection/foundation facts. No malformed U escapes by a typed antecedent. |
| `ec_rup` | Every `Ok(w)` now requires E,Z,k with `w=(E,(Z,k))` and `rup_refutes(V,C0,E,Z,k)`. `ec_sat` compares w to the entire supplied witness before using this relation for the exact CNF. | Prove active-map/high-water/E/Z invariants and reconstruction from the complete compact records; the result predicate alone does not express that reconstruction. No caller gains credit for another C0. |
| `ec_rule` | Result is zero or one, and one implies the independent `ev_rule` for the exact row/step. `ec_replay` tests equality to one, not an Ok tag. Parent indices/contexts are local rule premises; local success asserts no derivability of parents. | Prove the 24 dispatch branches and executable formation/open/substitution decisions; all-row formation and derivability induction belong to replay. |
| `ec_replay` | Every `Ok(w)` now requires `w=(J,(K,k))` for the actual inputs and `ev_derives(S,G,A,p,J,K,k)`. `ec_sat` uses this for every D entry; `ec_check` also consumes the exact returned tuple. | Prove all-row/earlier-parent invariant, exact endpoint and complete domain. The old equality-to-one-tuple antecedent admitted an unrelated Ok witness. |
| `ec_encode_node` | Every `Ok(w)` now requires `w=(id,next)` with an actual `EcEncodingWork next`. Atomic cases specify the atom lookup and all four work fields relative to input W; nonatoms specify supported tag, returned high=id and the current occurrence auxiliary entry. Recursive callers project id/next and continue from next; `ec_encoding` also appends a root unit. | This is a **partial local contract**. Exact subtree extension, child IDs, frame/prefix facts, ID formation and resource/termination hypotheses below require a stronger contract. Shape alone cannot justify reconstruction of `sat_encoding`. |
| `ec_encoding` | Every `Ok(w)` now requires an actual work W equal to w, `W.seen=keys(atoms)`, `W.auxiliary=auxiliary`, `ec_ids(W.high)=V`, `W.clauses=C0`, and `sat_encoding(S,G,F,atoms,auxiliary,V,C0)`. `ec_sat` consumes the encoding relation, not merely existence of an arbitrary work. | Prove outer traversal and recursive extension; strengthen from local frame facts to the independent exact occurrence/order/block relation. All returned field equalities reflect the final comparison in the body. |
| `ec_sat` | Already quantifies over every `Ok(witness)` and requires `ec_logical(Q,P,witness)`. Its SAT branch existentially recovers the actual payload and binds witness to its entire steps/states/last tuple; `ec_check` uses exactly this witness. | Prove composition of every instance replay, exact encoding and exact RUP comparison; resolve record/set identity. No truth follows from the success tag alone. |
| `ec_check` | Already quantifies over every `Ok(value)` and requires `value=(Q,(payload,witness))`, `Q=expected` and `ec_logical(Q,payload,witness)`. The consumer must freeze expected independently and bind the actual invocation. | Prove route composition, representation and full result shape. Origin admissibility, coverage, authentic bytes and production correspondence are external gates, not consequences of this predicate. |

Each existing body returns the indicated constructor (or propagates a child's
Err); `ec_rule` returns only zero/one. No body was changed in this round. The
strengthenings describe intended successful paths, not a promise that all
inputs succeed. Unsupported tags/profiles, malformed graphs, insufficient
structural limits and incomplete records remain refusing paths. Correctness
of that behavior requires a separate argument under #25.

## Missing recursive statement and hypotheses (#25)

The required local recursive refinement is: **starting at the supplied W,
encode exactly p's subtree at occurrence (index,path), returning its root ID
and a work extension**. It must preserve the existing clause prefix and all
auxiliary entries outside that subtree, extend seen by exactly its atoms,
allocate one fresh consecutive ID per nonatom in left-before-right postorder,
and append exactly their `sat_block` clauses in that order. An atom uses its
atom-map ID and emits no clauses; False allocates an ID and its one negative
unit block. A recursive call emits **no F-root unit**; the outer routine adds
that unit once. Child IDs must agree with `sat_node_id`/`sat_coordinates` for
the extended occurrence map, including repeated equal children with distinct
paths. These are subtree/state facts, not the global `sat_encoding` theorem
for all F and all root units.

Necessary hypotheses include a formed finite quantifier-free p in S,G; a
natural index and `sat_path(path)`; a finite functional atom map covering
the subtree with distinct positive IDs within the reserved atom range; a
valid work prefix with natural high at least that range, well-formed seen,
functional occurrence auxiliaries with unique in-range IDs and a complete
clause sequence; and disjointness of already allocated occurrences from this
subtree. The recursive left call must establish these hypotheses for the
right call and for the parent block, including fresh ID separation. Seen may
already contain a repeated atom. No freshness assumption may forbid that.
The root loop must connect its processed F prefix to these hypotheses.
Exact high increments, sequence concatenation, truth-row loop invariants and
supported tag/formation decomposition need separate statements.
The new shape predicate is explicitly insufficient to replace them.

Partial correctness is conditional on normal completion of recursive calls.
A separate structural measure and safe allocation/stack/arithmetic/resource
accounting are needed for termination/total normal return. `limit` bounds
selected structures; it is not an execution gas or measured memory theorem.
We record these gaps rather than asserting a global theorem on arbitrary
recursive inputs or requiring unavailable runtime features to draft them.

<a name="hand-reasoned-contract-controls-not-executed-tests"></a>

## Hand-reasoned contract controls

These are hypothetical return values checked against the independent relation
definitions, **not claims that a current body returns a bad value**. Set
examples use ordinary pair/foundation facts; record examples additionally
require the faithful set representation described above.

| Control | Hand reasoning |
| --- | --- |
| Replay wrong tuple | Fix a valid input derivation tuple t. `Ok(0)` or `Ok(t')` with t' different from t satisfied the old implication vacuously, even if t' was another valid proof. The new contract requires w=t as well as the input derivation. Intended `Ok(t)` meets both requirements. |
| RUP wrong shape | `Ok(0)` satisfied the old structured implication: zero cannot be a pair `(E,(Z,k))`. The new existential shape fails. For V={1}, C0=[{+1},{-1}], Add(3,empty,[1,2]) has U=[empty,{+1},{+1}], Z consisting of the exact initial/final maps with highs 2/3, and k=0. This intended `Ok((E,(Z,0)))` has the required shape and refutation. |
| Ordered hints | In the preceding two-unit example U includes initial and both post-hint assignments; `Ok(U)` satisfies the local relation. `Ok(0)` cannot: `rup_ordered` requires a nonempty hint sequence and a U sequence two entries longer than its last hint index. |
| Encoding wrong type/fields | `Ok(w)` for a set w with no work representation escaped the old typed antecedent. The new existential fails. Even a real W with wrong seen/auxiliary/V/clauses cannot pass by relying on an otherwise valid independent encoding; the returned field equalities now bind it. |
| Encoding intended work | Empty F/atoms/auxiliary/V/C0 returns work with all four fields zero. The independent empty occurrence/order/boundary witnesses satisfy `sat_encoding`. For F=[False] and no atoms, node encoding from empty work returns ID 1, high 1, empty seen, auxiliary {(0,empty)->1}, clauses=[{-1}]; outer encoding appends {+1}. This is the exact False truth table and root-unit correspondence, not a proof of refinement. |
| Node leaf/frame | For an atom p mapped to 1, `Ok((1,next))` with next.high=W.high, next.seen=W.seen union {p}, and unchanged auxiliary/clauses meets the new atomic contract. Wrong pair shape, non-work next, changed prefix clauses or a wrong atom ID cannot. The False case above meets the nonatom shape/high/entry clause; omitted or reordered descendant blocks require the recursive refinement to exclude. |
| Rule/SAT/public entry | A formed Hyp row with p in A returns one and satisfies `ev_rule`; an unknown step returns zero. The existing C01 complete SAT fixture and direct/refutation examples in [composition.miz](../tests/evidence/composition.miz) provide intended witnesses for `ec_sat`/`ec_check`. `Ok(0)`, a witness unequal to the supplied SAT tuple, or a public value with a different request/payload cannot satisfy their existing contracts. A well-shaped wrapper for stale expected also fails Q=expected. |
| Refusal distinction | `Err((2,detail))` has outer tag three and gets no success credit; a raw nonpair has left zero. Unknown, partial, exception or truncated-wire observations do not establish a normal Ok return and cannot be promoted to one by these implications. |

## Follow-up ownership

Formal proof is the primary assurance mechanism. #25 retains modular Algorithm
refinement, explicit invariants/contracts and measured memory/scalability.
The [#37 evidence plan](../formal/proof-plan-evidence.md) identifies reusable
prerequisite lemmas and encoding-model correspondence for those proofs.
#38 owns natural-number/test-ID and typed Result-like abstraction opportunities.
The [#24 handoff to #56](../README.md#proofs-and-evidence) preserves the same
proof requirements for the Tracer and Translation Checker.
Tests serve counterexample discovery, regressions, actual runtime/codec
integration and measurement. This round adds no dispatch dependencies,
mandatory #19 replay, process infrastructure or performance threshold. The
original 52 groups/nine targets, six additional targets and R17 controls
are retained. This implementer review made no claim of issue completion.
Independent delta re-audit, any refreshed head-bound receipt and owner
re-review are separate from it.

[structures]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/05.structures.md
[algorithms]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/20.algorithm_and_verification.md
[grammar]: https://github.com/aabaa/mizar-evo/blob/22d63fd0673b9b00e589ef4c363f67ca350277ec/doc/spec/en/appendix_a.grammar_summary.md
